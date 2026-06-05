using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.Configuration;
using System.Web.UI;

namespace WebApplication1
{
    public partial class ResetPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;

                // Check if user passed security verification
                if (Session["ResetEmail"] == null || Session["SecurityVerified"] == null)
                {
                    Response.Redirect("ForgotPassword.aspx");
                }
                else
                {
                    // MAKE SURE THE FORM IS VISIBLE when user passes security verification
                    pnlResetForm.Visible = true;
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            try
            {
                string newPassword = txtNewPassword.Text;
                string confirmPassword = txtConfirmPassword.Text;

                if (Session["ResetEmail"] == null)
                {
                    Response.Redirect("ForgotPassword.aspx");
                    return;
                }

                string email = Session["ResetEmail"].ToString();

                if (newPassword != confirmPassword)
                {
                    ShowMessage("Passwords do not match.", "danger");
                    return;
                }

                if (newPassword.Length < 8)
                {
                    ShowMessage("Password must be at least 8 characters long.", "danger");
                    return;
                }

                if (UpdatePassword(email, newPassword))
                {
                    // Hide the form and show success state
                    pnlResetForm.Visible = false;
                    pnlSuccess.Visible = true;

                    // Clear sessions
                    Session.Remove("ResetEmail");
                    Session.Remove("SecurityVerified");

                    // Don't redirect immediately, let user see success message
                    // The success panel has a manual login button
                }
                else
                {
                    ShowMessage("Error resetting password. Please try again.", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred. Please try again.", "danger");
            }
        }
        private bool UpdatePassword(string email, string newPassword)
        {
            string hashedPassword = HashPassword(newPassword);
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"UPDATE UserRegistration SET Password = @Password WHERE LOWER(Email) = @Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        private string HashPassword(string password)
        {
            using (var sha = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(password);
                byte[] hash = sha.ComputeHash(bytes);
                return BitConverter.ToString(hash).Replace("-", "").ToLowerInvariant();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Session.Remove("ResetEmail");
            Session.Remove("SecurityVerified");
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