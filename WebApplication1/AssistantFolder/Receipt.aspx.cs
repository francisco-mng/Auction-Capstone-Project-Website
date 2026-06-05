using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;

namespace WebApplication1.AssistantFolder
{
    public partial class Receipt : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
                LoadInvoices();
        }

        private void LoadInvoices(string filterStatus = "")
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    SELECT 
                        InvoiceID,
                        InvoiceNumber,
                        Name,
                        ItemName,
                        SaleAmount,
                        Commission,
                        NetAmount,
                        InvoiceDate,
                        CASE WHEN PayoutID IS NULL THEN 'Awaiting Payment' ELSE 'Paid' END AS PaymentStatus
                    FROM InvoiceWebsite";

                if (!string.IsNullOrEmpty(filterStatus))
                    sql += " WHERE CASE WHEN PayoutID IS NULL THEN 'Awaiting Payment' ELSE 'Paid' END = @Status";

                sql += " ORDER BY InvoiceDate DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    if (!string.IsNullOrEmpty(filterStatus))
                        cmd.Parameters.AddWithValue("@Status", filterStatus);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvInvoices.DataSource = dt;
                        gvInvoices.DataBind();
                    }
                }
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadInvoices(ddlStatusFilter.SelectedValue);
        }
    }
}