using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using WebApplication1; // so you can access InvoiceManager
using WebApplication1.Helper;

namespace WebApplication1.AssistantFolder
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Session["IsAuthenticated"] is bool isAuth) || !isAuth)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if ((Session["UserRole"]?.ToString() ?? "") != "Assistant")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnGenerateInvoices_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    con.Open();

                    // Step 1: finalize winners
                    string finalizeSql = @"
                UPDATE i
                SET i.WinnerId = b.BidderId
                FROM WebsiteItemListings i
                INNER JOIN (
                    SELECT ItemId, BidderId, MAX(Amount) AS MaxBid
                    FROM WebsiteBids
                    GROUP BY ItemId, BidderId
                ) b ON i.ItemId = b.ItemId
                WHERE ISNULL(i.EndDate, DATEADD(DAY, 7, i.ApprovedAt)) < GETDATE()
                  AND i.WinnerId IS NULL;
            ";
                    using (SqlCommand cmd = new SqlCommand(finalizeSql, con))
                    {
                        cmd.ExecuteNonQuery();
                    }

                    // Step 2: generate invoices
                    int count = InvoiceManager.GenerateInvoices();

                    lblStatus.CssClass = "text-success";
                    lblStatus.Text = $"{count} invoice(s) generated successfully.";
                }
            }
            catch (Exception ex)
            {
                lblStatus.CssClass = "text-danger";
                lblStatus.Text = $"Error: {ex.Message}";
            }
        }
    }
}
