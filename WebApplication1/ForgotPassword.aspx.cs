using System;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI;

namespace WebApplication1
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;
            }
        }

        protected void btnSendOTP_Click(object sender, EventArgs e)
        {
            try
            {
                string email = txtEmail.Text.Trim().ToLower();

                if (!IsValidEmail(email))
                {
                    ShowMessage("Please enter a valid email address.", "danger");
                    return;
                }

                if (!UserExists(email))
                {
                    ShowMessage("If an account with this email exists, you will be redirected to security verification.", "info");
                    return;
                }

                // Store email in session and redirect to security question page
                Session["ResetEmail"] = email;
                Response.Redirect("SecurityVerification.aspx");
            }
            catch (Exception )
            {
                ShowMessage("An error occurred. Please try again.", "danger");
            }
        }

        private bool UserExists(string email)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT COUNT(*) FROM UserRegistration WHERE LOWER(Email) = @Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }

        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Login.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type}";
            lblMessage.Visible = true;
        }
    }
}