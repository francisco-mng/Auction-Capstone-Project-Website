using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace WebApplication1.UserFolder
{
    public partial class Payouts : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMyPayouts();
            }
        }

        private void LoadMyPayouts()
        {
            if (Session["UserId"] == null) return;
            int userId = Convert.ToInt32(Session["UserId"]);

            string sql = @"
                SELECT sp.PayoutID, inv.InvoiceNumber, il.ItemName, sp.Amount, sp.Status,
                       sp.CreatedAt, sp.ApprovedAt
                FROM SellerPayoutWebsite sp
                INNER JOIN InvoiceWebsite inv ON sp.InvoiceID = inv.InvoiceID
                INNER JOIN WebsiteItemListings il ON sp.ItemID = il.ItemID
                WHERE sp.SellerID = @SellerID
                ORDER BY sp.CreatedAt DESC";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SellerID", userId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvMyPayouts.DataSource = dt;
                gvMyPayouts.DataBind();
            }
        }
    }
}
