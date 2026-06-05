using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.UserFolder
{
    public partial class AuctionDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!(Session["IsAuthenticated"] is bool isAuth) || !isAuth)
                {
                    Response.Redirect("/Login.aspx");
                    return;
                }

                LoadDashboardStats();
                LoadRecentActivity();
            }
        }

        private void LoadDashboardStats()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                try
                {
                    // Active Listings Count
                    string sqlActive = "SELECT COUNT(*) FROM WebsiteItemListings WHERE UserID = @UserID AND Status = 'Active'";
                    SqlCommand cmdActive = new SqlCommand(sqlActive, conn);
                    cmdActive.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();
                    lblActiveListings.Text = cmdActive.ExecuteScalar()?.ToString() ?? "0";
                    conn.Close();

                    // Winning Bids Count
                    string sqlWinning = @"
                        SELECT COUNT(*) FROM WebsiteBids b
                        INNER JOIN WebsiteItemListings i ON b.ItemId = i.ItemId
                        WHERE b.BidderId = @UserID AND b.Amount = (
                            SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = b.ItemId
                        ) AND i.Status = 'Active'";
                    SqlCommand cmdWinning = new SqlCommand(sqlWinning, conn);
                    cmdWinning.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();
                    lblWinningBids.Text = cmdWinning.ExecuteScalar()?.ToString() ?? "0";
                    conn.Close();

                    // Pending Payouts Count
                    string sqlPayouts = "SELECT COUNT(*) FROM SellerPayoutWebsite WHERE SellerID = @UserID AND Status = 'Pending'";
                    SqlCommand cmdPayouts = new SqlCommand(sqlPayouts, conn);
                    cmdPayouts.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();
                    lblPendingPayouts.Text = cmdPayouts.ExecuteScalar()?.ToString() ?? "0";
                    conn.Close();

                    // Unread Notifications Count
                    string sqlNotif = "SELECT COUNT(*) FROM Notification WHERE UserID = @UserID AND (isRead = 0 OR isRead IS NULL)";
                    SqlCommand cmdNotif = new SqlCommand(sqlNotif, conn);
                    cmdNotif.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();
                    object notifResult = cmdNotif.ExecuteScalar();
                    lblUnreadNotif.Text = notifResult?.ToString() ?? "0";
                    conn.Close();
                }
                catch
                {
                    // If there's any error, set all to 0 and continue
                    lblActiveListings.Text = "0";
                    lblWinningBids.Text = "0";
                    lblPendingPayouts.Text = "0";
                    lblUnreadNotif.Text = "0";
                }
            }
        }

        private void LoadRecentActivity()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    SELECT 
                        'Bid Placed' as ActivityType,
                        i.ItemName,
                        b.Amount,
                        b.PlacedAt as ActivityDate,
                        CASE 
                            WHEN b.Amount = (SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = b.ItemId) THEN 'Winning'
                            ELSE 'Outbid'
                        END as Status
                    FROM WebsiteBids b
                    INNER JOIN WebsiteItemListings i ON b.ItemId = i.ItemId
                    WHERE b.BidderId = @UserID
                    UNION ALL
                    SELECT 
                        'Item Listed' as ActivityType,
                        ItemName,
                        StartingPrice as Amount,
                        ListedAt as ActivityDate,
                        Status
                    FROM WebsiteItemListings
                    WHERE UserID = @UserID
                    ORDER BY ActivityDate DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRecentActivity.DataSource = dt;
                gvRecentActivity.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // GridView will automatically refresh due to data source parameters
        }

        protected void gvActiveAuctions_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Select")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int itemId = Convert.ToInt32(gvActiveAuctions.DataKeys[index].Value);

                // Show bid section
                bidSection.Visible = true;
                lblSelectedItem.Text = "Selected Item: " + gvActiveAuctions.Rows[index].Cells[2].Text; // Item Name column
                ViewState["SelectedItemId"] = itemId;
                lblBidStatus.Text = "Enter your maximum bid amount above";
            }
        }

        protected void btnPlaceBid_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedItemId"] == null)
            {
                lblBidStatus.Text = "Please select an item first!";
                return;
            }

            if (string.IsNullOrEmpty(txtBidAmount.Text) || !decimal.TryParse(txtBidAmount.Text, out decimal bidAmount))
            {
                lblBidStatus.Text = "Please enter a valid bid amount!";
                return;
            }

            int itemId = (int)ViewState["SelectedItemId"];
            int userId = Convert.ToInt32(Session["UserID"]);

            try
            {
                // Check if user is trying to bid on their own item
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    string checkSql = "SELECT UserID FROM WebsiteItemListings WHERE ItemId = @ItemId";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@ItemId", itemId);
                    conn.Open();
                    int itemOwnerId = (int)checkCmd.ExecuteScalar();
                    conn.Close();

                    if (itemOwnerId == userId)
                    {
                        lblBidStatus.Text = "You cannot bid on your own item!";
                        return;
                    }

                    // Check current highest bid
                    string currentBidSql = "SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = @ItemId";
                    SqlCommand currentBidCmd = new SqlCommand(currentBidSql, conn);
                    currentBidCmd.Parameters.AddWithValue("@ItemId", itemId);
                    conn.Open();
                    object currentBidObj = currentBidCmd.ExecuteScalar();
                    decimal currentBid = currentBidObj == DBNull.Value ? 0 : Convert.ToDecimal(currentBidObj);
                    conn.Close();

                    if (bidAmount <= currentBid)
                    {
                        lblBidStatus.Text = $"Bid must be higher than current bid of {currentBid:C}!";
                        return;
                    }

                    // Insert bid
                    DSInsertBid.InsertParameters["ItemId"].DefaultValue = itemId.ToString();
                    DSInsertBid.InsertParameters["BidderId"].DefaultValue = userId.ToString();
                    DSInsertBid.InsertParameters["Amount"].DefaultValue = bidAmount.ToString();
                    DSInsertBid.Insert();

                    // Refresh data
                    gvActiveAuctions.DataBind();
                    LoadDashboardStats();
                    LoadRecentActivity();

                    lblBidStatus.Text = $"Bid of {bidAmount:C} placed successfully!";
                    txtBidAmount.Text = "";
                    bidSection.Visible = false;

                    // Create notification for item owner
                    CreateBidNotification(itemId, userId, bidAmount);
                }
            }
            catch (Exception)
            {
                lblBidStatus.Text = "Error placing bid. Please try again.";
            }
        }

        private void CreateBidNotification(int itemId, int bidderId, decimal amount)
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    INSERT INTO Notification (UserID, NotificationType, RelatedItemType, ItemID, Message, isRead, TimeCreated)
                    SELECT 
                        i.UserID,
                        'NewBid',
                        'Item',
                        @ItemId,
                        CONCAT('New bid of ', @Amount, ' placed on your item: ', i.ItemName),
                        0,
                        GETDATE()
                    FROM WebsiteItemListings i
                    WHERE i.ItemId = @ItemId";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@ItemId", itemId);
                cmd.Parameters.AddWithValue("@Amount", amount.ToString("C"));

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void btnSellItem_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyItems.aspx");
        }

        protected void btnViewBids_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyBids.aspx");
        }

        protected void btnViewInvoices_Click(object sender, EventArgs e)
        {
            Response.Redirect("Invoices.aspx");
        }
    }
}