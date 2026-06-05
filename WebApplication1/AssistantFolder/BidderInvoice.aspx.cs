using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.AssistantFolder
{
    public partial class BidderInvoice : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadUsers();
        }

        private void LoadUsers()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT UserId, Email FROM UserRegistration ORDER BY Name";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    con.Open();
                    ddlUsers.DataSource = cmd.ExecuteReader();
                    ddlUsers.DataTextField = "Email";
                    ddlUsers.DataValueField = "UserId";
                    ddlUsers.DataBind();
                }
            }

            ddlUsers.Items.Insert(0, new ListItem("-- Select User --", "0"));
        }

        protected void ddlUsers_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlUsers.SelectedValue != "0")
                LoadInvoices(int.Parse(ddlUsers.SelectedValue));
            else
                gvBidderInvoices.DataSource = null;

            gvBidderInvoices.DataBind();
        }

        private void LoadInvoices(int userId)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    SELECT 
                        InvoiceID,
                        InvoiceNumber,
                        ItemName,
                        SaleAmount,
                        Commission,
                        NetAmount,
                        InvoiceDate,
                        PaymentStatus
                    FROM InvoiceWebsite
                    WHERE Name = (SELECT Name FROM UserRegistration WHERE UserId=@UserId)
                    ORDER BY InvoiceDate DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvBidderInvoices.DataSource = dt;
                    gvBidderInvoices.DataBind();
                }
            }
        }

        protected void btnMarkPaid_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int invoiceId = int.Parse(btn.CommandArgument);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    UPDATE InvoiceWebsite
                    SET PaymentStatus = 'Paid'
                    WHERE InvoiceID = @InvoiceID";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@InvoiceID", invoiceId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            lblStatus.Text = "Invoice marked as PAID.";
            lblStatus.CssClass = "text-success";

            LoadInvoices(int.Parse(ddlUsers.SelectedValue));
        }
    }
}
