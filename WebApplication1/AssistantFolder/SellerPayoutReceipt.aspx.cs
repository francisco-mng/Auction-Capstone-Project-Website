using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.AssistantFolder
{
    public partial class SellerPayoutReceipt : System.Web.UI.Page
    {
        // Make connStr accessible to the whole class
        string connStr = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["pid"] != null)
                {
                    int payoutId = Convert.ToInt32(Request.QueryString["pid"]);
                    LoadInvoice(payoutId);
                }
            }
        }

        private void LoadInvoice(int payoutId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM InvoiceWebsite WHERE PayoutID=@id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", payoutId);
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblInvoiceNumber.Text = reader["InvoiceNumber"].ToString();
                    lblName.Text = reader["Name"].ToString();
                    lblItem.Text = reader["ItemName"].ToString();
                    lblSale.Text = Convert.ToDecimal(reader["SaleAmount"]).ToString("C");
                    lblCommission.Text = Convert.ToDecimal(reader["Commission"]).ToString("C");
                    lblNet.Text = Convert.ToDecimal(reader["NetAmount"]).ToString("C");
                    lblDate.Text = Convert.ToDateTime(reader["InvoiceDate"]).ToString("dd/MM/yyyy");
                }
            }
        }
    }
}
