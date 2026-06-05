using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.ManagerFolder
{
    public partial class PaymentApproval : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadPayouts();
        }
        private void LoadPayouts()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                          SELECT 
                          sp.PayoutID, 
                          inv.InvoiceNumber, 
                          (u.Name + ' ' + u.Surname) AS SellerName, 
                          sp.Amount, 
                          sp.Status, 
                          sp.CreatedAt AS RequestedAt, 
                          sp.ApprovedAt
                          FROM SellerPayoutWebsite sp
                          INNER JOIN InvoiceWebsite inv ON sp.InvoiceID = inv.InvoiceID
                          INNER JOIN UserRegistration u ON sp.SellerID = u.UserID
                          ORDER BY sp.CreatedAt DESC";


                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvPayouts.DataSource = dt;
                    gvPayouts.DataBind();
                }
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int payoutId = Convert.ToInt32(btn.CommandArgument);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    UPDATE SellerPayoutWebsite
                    SET Status = 'Approved', ApprovedAt = GETDATE()
                    WHERE PayoutID = @PayoutID";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@PayoutID", payoutId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            lblStatus.Text = $"Payout ID {payoutId} approved successfully.";
            lblStatus.CssClass = "text-success";
            LoadPayouts(); // Refresh grid
        }
    }
}