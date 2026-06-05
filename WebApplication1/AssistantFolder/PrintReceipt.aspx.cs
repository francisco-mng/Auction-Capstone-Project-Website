using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;

namespace WebApplication1.Assistant
{
    public partial class PrintReceipt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["PayoutID"] != null)
                {
                    int payoutId = Convert.ToInt32(Request.QueryString["PayoutID"]);
                    LoadPayoutReceipt(payoutId);
                }
                else
                {
                    lblReceipt.Text = "<p class='text-danger'>Invalid Payout ID.</p>";
                }
            }
        }

        private void LoadPayoutReceipt(int payoutId)
        {
            string sql = @"
                SELECT 
                    sp.PayoutID,
                    inv.InvoiceNumber,
                    u.Name + ' ' + u.Surname AS SellerName,
                    u.Email,
                    il.ItemName,
                    sp.Amount,
                    sp.Status,
                    CONVERT(varchar, sp.CreatedAt, 120) AS RequestedAt,
                    CONVERT(varchar, sp.ApprovedAt, 120) AS ApprovedAt,
                    CONVERT(varchar, sp.PaidAt, 120) AS PaidAt
                FROM SellerPayoutWebsite sp
                INNER JOIN InvoiceWebsite inv ON sp.InvoiceID = inv.InvoiceID
                INNER JOIN WebsiteItemListings il ON sp.ItemID = il.ItemID
                INNER JOIN UserRegistration u ON sp.SellerID = u.UserID
                WHERE sp.PayoutID = @PayoutID";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@PayoutID", payoutId);
                con.Open();

                using (SqlDataReader rdr = cmd.ExecuteReader())
                {
                    if (rdr.Read())
                    {
                        StringBuilder sb = new StringBuilder();
                        sb.Append("<table class='table table-bordered'>");
                        sb.AppendFormat("<tr><th>Receipt #: </th><td>{0}</td></tr>", rdr["PayoutID"]);
                        sb.AppendFormat("<tr><th>Invoice #: </th><td>{0}</td></tr>", rdr["InvoiceNumber"]);
                        sb.AppendFormat("<tr><th>Seller Name: </th><td>{0}</td></tr>", rdr["SellerName"]);
                        sb.AppendFormat("<tr><th>Email: </th><td>{0}</td></tr>", rdr["Email"]);
                        sb.AppendFormat("<tr><th>Item: </th><td>{0}</td></tr>", rdr["ItemName"]);
                        sb.AppendFormat("<tr><th>Amount: </th><td>{0:C}</td></tr>", rdr["Amount"]);
                        sb.AppendFormat("<tr><th>Status: </th><td>{0}</td></tr>", rdr["Status"]);
                        sb.AppendFormat("<tr><th>Requested At: </th><td>{0}</td></tr>", rdr["RequestedAt"]);
                        sb.AppendFormat("<tr><th>Approved At: </th><td>{0}</td></tr>", rdr["ApprovedAt"]);
                        sb.AppendFormat("<tr><th>Paid At: </th><td>{0}</td></tr>", rdr["PaidAt"]);
                        sb.Append("</table>");

                        sb.Append("<br /><br />");
                        sb.Append("<p><strong>Signature: ______________________</strong></p>");
                        sb.Append("<p>Date: _______________</p>");

                        lblReceipt.Text = sb.ToString();
                    }
                    else
                    {
                        lblReceipt.Text = "<p class='text-danger'>Payout not found.</p>";
                    }
                }
            }
        }
    }
}
