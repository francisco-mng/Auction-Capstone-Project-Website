using System;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Web.Configuration;
using System.Web.UI;

namespace WebApplication1
{
    public partial class VerifyResetCode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;

                if (Session["ResetEmail"] != null)
                {
                    string email = Session["ResetEmail"].ToString();
                    litEmail.Text = MaskEmail(email);
                }
                else
                {
                    Response.Redirect("~/ForgotPassword.aspx");
                }
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            try
            {
                string enteredOTP = txtOTP.Text.Trim();

                if (Session["ResetEmail"] == null)
                {
                    Response.Redirect("~/ForgotPassword.aspx");
                    return;
                }

                string email = Session["ResetEmail"].ToString();

                if (string.IsNullOrEmpty(enteredOTP) || enteredOTP.Length != 6)
                {
                    ShowMessage("Please enter a valid 6-digit code.", "danger");
                    return;
                }

                // Verify OTP against database
                if (VerifyOTPInDatabase(email, enteredOTP))
                {
                    Session["OTPVerified"] = true;
                    Response.Redirect("~/ResetPassword.aspx");
                }
                else
                {
                    ShowMessage("Invalid or expired code. Please try again.", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred. Please try again.", "danger");
            }
        }

        protected void btnResend_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["ResetEmail"] == null)
                {
                    Response.Redirect("~/ForgotPassword.aspx");
                    return;
                }

                string email = Session["ResetEmail"].ToString();

                // Generate new OTP
                string newOTP = GenerateOTP();
                DateTime expiryTime = DateTime.Now.AddMinutes(10);

                if (StoreOTP(email, newOTP, expiryTime) && SendOTPEmail(email, newOTP))
                {
                    ShowMessage("New code has been sent to your email.", "success");
                }
                else
                {
                    ShowMessage("Error sending new code. Please try again.", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred. Please try again.", "danger");
            }
        }

        private bool VerifyOTPInDatabase(string email, string enteredOTP)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT COUNT(*) FROM UserRegistration 
                               WHERE LOWER(Email) = @Email 
                               AND ResetOTP = @OTP 
                               AND OTPExpiry > @CurrentTime";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@OTP", enteredOTP);
                cmd.Parameters.AddWithValue("@CurrentTime", DateTime.Now);

                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }

        private string GenerateOTP()
        {
            Random random = new Random();
            return random.Next(100000, 999999).ToString();
        }

        private bool StoreOTP(string email, string otp, DateTime expiry)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"UPDATE UserRegistration 
                               SET ResetOTP = @OTP, 
                                   OTPExpiry = @Expiry,
                                   OTPAttempts = 0
                               WHERE LOWER(Email) = @Email";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@OTP", otp);
                cmd.Parameters.AddWithValue("@Expiry", expiry);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        private bool SendOTPEmail(string email, string otp)
        {
            try
            {
                using (SmtpClient client = new SmtpClient())
                {
                    MailMessage message = new MailMessage();
                    message.From = new MailAddress("auctiontradehouse.za@gmail.com", "Auction Trade House");
                    message.To.Add(email);
                    message.Subject = "New Verification Code - Password Reset";
                    message.IsBodyHtml = true;

                    string emailBody = $@"
                        <div style='font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;'>
                            <h2 style='color: #333;'>New Verification Code</h2>
                            <p>Here is your new verification code:</p>
                            <div style='background: #f8f9fa; border: 2px dashed #dee2e6; padding: 20px; text-align: center; margin: 20px 0;'>
                                <h1 style='color: #28a745; margin: 0; letter-spacing: 5px;'>{otp}</h1>
                            </div>
                            <p style='color: #6c757d; font-size: 14px;'>
                                This code will expire in 10 minutes.
                            </p>
                        </div>";

                    message.Body = emailBody;
                    client.Send(message);
                    return true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Email sending failed: {ex.Message}");
                return false;
            }
        }

        private string MaskEmail(string email)
        {
            var parts = email.Split('@');
            if (parts.Length == 2)
            {
                var username = parts[0];
                var domain = parts[1];

                if (username.Length > 2)
                {
                    var maskedUsername = username.Substring(0, 2) + new string('*', username.Length - 2);
                    return maskedUsername + "@" + domain;
                }
            }
            return email;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Session.Remove("ResetEmail");
            Response.Redirect("~/ForgotPassword.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type}";
            lblMessage.Visible = true;
        }
    }
}