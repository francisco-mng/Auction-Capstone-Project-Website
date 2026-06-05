using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.UserFolder
{
    public partial class Invoices : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadInvoices();
        }
        private void LoadInvoices()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    SELECT 
                        InvoiceNumber,
                        ItemName,
                        SaleAmount,
                        Commission,
                        NetAmount,
                        InvoiceDate,
                        CASE 
                            WHEN PayoutID IS NULL THEN 'Awaiting Payment'
                            ELSE 'Paid'
                        END AS PaymentStatus
                    FROM InvoiceWebsite
                    WHERE PayoutID IS NULL OR PayoutID IN (
                        SELECT invoiceID FROM InvoiceWebsite WHERE Name = (
                            SELECT Surname FROM UserRegistration WHERE UserId = @UserId
                        )
                    )
                    AND Name = (
                        SELECT Name FROM UserRegistration WHERE UserId = @UserId
                    )
                    ORDER BY InvoiceDate DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            gvInvoices.DataSource = dt;
                            gvInvoices.DataBind();
                            lblMessage.Text = "";
                        }
                        else
                        {
                            gvInvoices.DataSource = null;
                            gvInvoices.DataBind();
                            lblMessage.Text = "No invoices found.";
                        }
                    }
                }
            }
        }
    }
}