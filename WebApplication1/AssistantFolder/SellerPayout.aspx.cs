using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WebApplication1.Assistant
{
    public partial class SellerPayout : System.Web.UI.Page
    {
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadSellerPayouts();
        }

        private void LoadSellerPayouts()
        {
            string search = txtSearch.Text.Trim();

            string sql = @"
                SELECT 
                    sp.PayoutID,
                    inv.InvoiceNumber,
                    il.ItemName,
                    (u.Name + ' ' + u.Surname) AS SellerName,
                    sp.Amount,
                    sp.Status
                FROM SellerPayoutWebsite sp
                INNER JOIN InvoiceWebsite inv ON sp.InvoiceID = inv.InvoiceID
                INNER JOIN WebsiteItemListings il ON sp.ItemID = il.ItemID
                INNER JOIN UserRegistration u ON sp.SellerID = u.UserID
                WHERE u.Email LIKE '%' + @Search + '%'
                OR u.Name LIKE '%' + @Search + '%'
                OR u.Surname LIKE '%' + @Search + '%'
                ORDER BY sp.CreatedAt DESC";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlDataAdapter da = new SqlDataAdapter(sql, con))
            {
                da.SelectCommand.Parameters.AddWithValue("@Search", search);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvSellerPayout.DataSource = dt;
                gvSellerPayout.DataBind();
            }
        }

        protected void btnPrint_Click(object sender, EventArgs e)
        {
            int payoutId = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);

            Response.Redirect("PrintReceipt.aspx?PayoutID=" + payoutId);
        }
    }
}
