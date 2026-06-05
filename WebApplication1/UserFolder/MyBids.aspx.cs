using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1
{
    public partial class MyBids : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadMyBids();
        }

        private void LoadMyBids()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("/Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
            SELECT 
                b.BidId,
                b.ItemId,
                i.ItemName,
                b.Amount AS YourBid,
                hb.CurrentHighestBid,
                ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) AS EndDate,
                i.WinnerId,
                b.BidderId,
                i.ApprovedAt,
                CASE 
                    WHEN GETDATE() < ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) 
                         AND b.Amount = hb.CurrentHighestBid THEN 'Leading'
                    WHEN GETDATE() < ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) 
                         AND b.Amount < hb.CurrentHighestBid THEN 'Outbid'
                    WHEN GETDATE() >= ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) 
                         AND i.WinnerId = b.BidderId THEN 'Won'
                    WHEN GETDATE() >= ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) 
                         AND i.WinnerId <> b.BidderId THEN 'Lost'
                    ELSE 'Unknown'
                END AS BidStatus
            FROM WebsiteBids b
            INNER JOIN WebsiteItemListings i ON b.ItemId = i.ItemId
            CROSS APPLY (SELECT MAX(Amount) AS CurrentHighestBid FROM WebsiteBids WHERE ItemId = b.ItemId) hb
            WHERE b.BidderId = @UserID
            ORDER BY ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) DESC, b.PlacedAt DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        // Ensure EndDate is never null
                        foreach (DataRow row in dt.Rows)
                        {
                            if (row["EndDate"] == DBNull.Value && row["ApprovedAt"] != DBNull.Value)
                            {
                                row["EndDate"] = ((DateTime)row["ApprovedAt"]).AddDays(7);
                            }
                        }

                        if (dt.Rows.Count > 0)
                        {
                            gvMyBids.DataSource = dt;
                            gvMyBids.DataBind();
                            lblMessage.Text = "";
                        }
                        else
                        {
                            gvMyBids.DataSource = null;
                            gvMyBids.DataBind();
                            lblMessage.Text = "You have not placed any bids yet.";
                        }
                    }
                }
            }
        }

    }
}
