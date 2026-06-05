using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Auction : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadAuctionItems();
        }

        private void LoadAuctionItems()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    SELECT 
                        ItemID,
                        ItemName,
                        Description,
                        StartingPrice,
                        FinalPrice,
                        ApprovedAt,
                        EndDate
                    FROM WebsiteItemListings
                    WHERE Status='Approved'
                    ORDER BY ApprovedAt DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptAuctionItems.DataSource = dt;
                    rptAuctionItems.DataBind();
                }
            }
        }

        // RenderPhotos: returns markup for carousel slides. Supports two storage modes:
        // - FilePath (URL or virtual path) stored in WebsiteItemPhotos.FilePath
        // - Binary data stored in WebsiteItemPhotos.FileData (served via GetImage.ashx?photoId=...)
        public string RenderPhotos(object itemIdObj)
        {
            if (itemIdObj == null || itemIdObj == DBNull.Value)
                return GetNoImagePlaceholder();

            int itemId = Convert.ToInt32(itemIdObj);
            var imageUrls = new List<string>();

            try
            {
                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    // Select PhotoID and FilePath. If FilePath is null/empty, we'll fall back to the image handler that serves FileData.
                    string sql = "SELECT PhotoID, FilePath FROM WebsiteItemPhotos WHERE ItemId=@ItemId ORDER BY UploadedAt ASC";
                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@ItemId", itemId);
                        con.Open();
                        using (var rdr = cmd.ExecuteReader())
                        {
                            while (rdr.Read())
                            {
                                int photoId = rdr["PhotoID"] != DBNull.Value ? Convert.ToInt32(rdr["PhotoID"]) : 0;
                                string filePath = rdr.IsDBNull(1) ? null : rdr.GetString(1);

                                string imageUrl;
                                if (!string.IsNullOrEmpty(filePath))
                                {
                                    // Stored as path/URL on disk or virtual path
                                    imageUrl = ResolveUrl(filePath);
                                }
                                else if (photoId > 0)
                                {
                                    // Stored as binary in DB — use handler to stream the bytes
                                    imageUrl = ResolveUrl($"~/GetImage.ashx?photoId={photoId}");
                                }
                                else
                                {
                                    // Nothing usable for this row — skip
                                    continue;
                                }

                                imageUrls.Add(imageUrl);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading images for item {itemId}: {ex.Message}");
            }

            if (imageUrls.Count == 0)
                return GetNoImagePlaceholder();

            return BuildImageCarousel(imageUrls);
        }

        private string GetNoImagePlaceholder()
        {
            string placeholderUrl = ResolveUrl("~/Images/no-image.png");
            return $@"
        <div class='carousel-item active'>
            <img src='{placeholderUrl}' class='d-block w-100 img-thumbnail' style='height:200px; object-fit:cover;' />
            <div class='text-center text-muted py-2'>No image available</div>
        </div>";
        }

        private string BuildImageCarousel(List<string> imageUrls)
        {
            var sb = new StringBuilder();
            bool first = true;

            // Prepare the pipe-separated list for modal navigation and escape it for JS safely
            string allImages = string.Join("|", imageUrls);
            string allImagesJs = HttpUtility.JavaScriptStringEncode(allImages);

            foreach (var imageUrl in imageUrls)
            {
                // JS-encode the single image URL to safely embed inside onclick attribute
                string imageUrlJs = HttpUtility.JavaScriptStringEncode(imageUrl);
                string onerrorFallback = ResolveUrl("~/Images/no-image.png");

                sb.Append($@"
            <div class='carousel-item {(first ? "active" : "")}'>
                <img src='{imageUrl}' 
                     class='d-block w-100 img-thumbnail auction-image' 
                     style='cursor:pointer; height:200px; object-fit:cover;' 
                     onclick=""event.stopPropagation(); showFullImage('{imageUrlJs}','{allImagesJs}')""
                     onerror=""this.src='{onerrorFallback}'""/>
            </div>");
                first = false;
            }

            return sb.ToString();
        }

        public string FormatStartDate(object approvedAtObj)
        {
            if (approvedAtObj == DBNull.Value) return "-";
            DateTime start = Convert.ToDateTime(approvedAtObj);
            return start.ToString("yyyy-MM-dd HH:mm");
        }

        public string FormatEndDate(object endDateObj, object approvedAtObj)
        {
            if (endDateObj != DBNull.Value)
                return Convert.ToDateTime(endDateObj).ToString("yyyy-MM-dd HH:mm");
            if (approvedAtObj != DBNull.Value)
                return Convert.ToDateTime(approvedAtObj).AddDays(7).ToString("yyyy-MM-dd HH:mm");
            return "-";
        }

        protected void btnBid_Click(object sender, EventArgs e)
        {
            if (Session["IsAuthenticated"] == null || !(bool)Session["IsAuthenticated"])
            {
                Response.Redirect("/Login.aspx");
                return;
            }

            var btn = (Button)sender;
            RepeaterItem item = (RepeaterItem)btn.NamingContainer;
            int itemId = Convert.ToInt32(btn.CommandArgument);

            TextBox txtBid = (TextBox)item.FindControl("txtBid");
            Label lblBidError = (Label)item.FindControl("lblBidError");

            if (!decimal.TryParse(txtBid.Text, out decimal bidAmount))
            {
                lblBidError.Text = "Enter a valid number.";
                return;
            }

            decimal currentBid = 0;
            decimal startingPrice = 0;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                con.Open();
                // Get current bid and starting price
                string sql = "SELECT FinalPrice, StartingPrice FROM WebsiteItemListings WHERE ItemID=@ItemID";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@ItemID", itemId);
                    using (var rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            currentBid = rdr["FinalPrice"] != DBNull.Value ? Convert.ToDecimal(rdr["FinalPrice"]) : 0;
                            startingPrice = Convert.ToDecimal(rdr["StartingPrice"]);
                        }
                    }
                }

                decimal minimumBid = currentBid > 0 ? currentBid + 200 : startingPrice;

                if (bidAmount < minimumBid)
                {
                    lblBidError.Text = $"Your bid must be at least R{minimumBid}.";
                    return;
                }

                // Insert bid
                string insertSql = "INSERT INTO WebsiteBids (ItemId, BidderId, Amount, PlacedAt) VALUES (@ItemId, @BidderId, @Amount, @PlacedAt); " +
                                   "UPDATE WebsiteItemListings SET FinalPrice=@Amount WHERE ItemID=@ItemID;";

                using (SqlCommand cmd = new SqlCommand(insertSql, con))
                {
                    cmd.Parameters.AddWithValue("@ItemId", itemId);
                    cmd.Parameters.AddWithValue("@BidderId", Session["UserID"]);
                    cmd.Parameters.AddWithValue("@Amount", bidAmount);
                    cmd.Parameters.AddWithValue("@PlacedAt", DateTime.Now);
                    cmd.ExecuteNonQuery();
                }
            }

            lblBidError.Text = "Bid placed successfully!";
            txtBid.Text = ""; // clear after success
            LoadAuctionItems(); // refresh repeater
        }

        protected void rptAuctionItems_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                var row = (DataRowView)e.Item.DataItem;

                DateTime endDate;
                if (row["EndDate"] != DBNull.Value)
                    endDate = Convert.ToDateTime(row["EndDate"]);
                else if (row["ApprovedAt"] != DBNull.Value)
                    endDate = Convert.ToDateTime(row["ApprovedAt"]).AddDays(7);
                else
                    return;

                DateTime now = DateTime.Now;

                Panel pnlBid = (Panel)e.Item.FindControl("pnlBid");
                HtmlGenericControl cardDiv = (HtmlGenericControl)e.Item.FindControl("cardDiv");

                if (now > endDate)
                {
                    // Auction ended → gray out card, disable bid
                    cardDiv.Attributes.Add("style", "opacity:0.5; pointer-events:none;");
                    pnlBid.Visible = false;
                }
            }
        }

        protected void Timer1_Tick(object sender, EventArgs e)
        {
            LoadAuctionItems(); // refresh every 15 seconds
        }
    }
}