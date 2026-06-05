using System;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI;

namespace WebApplication1
{
    public partial class SecurityVerification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;

                if (Session["ResetEmail"] == null)
                {
                    Response.Redirect("~/ForgotPassword.aspx");
                    return;
                }

                // Display the user's security question
                DisplaySecurityQuestion();
            }
        }

        private void DisplaySecurityQuestion()
        {
            string email = Session["ResetEmail"].ToString();
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT SecurityQuestion FROM UserRegistration WHERE LOWER(Email) = @Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();

                string securityQuestion = cmd.ExecuteScalar()?.ToString();

                if (!string.IsNullOrEmpty(securityQuestion))
                {
                    litSecurityQuestion.Text = GetQuestionText(securityQuestion);
                }
                else
                {
                    ShowMessage("Security question not found for this account.", "danger");
                }
            }
        }

        private string GetQuestionText(string questionKey)
        {
            switch (questionKey)
            {
                case "pet": return "What was the name of your first pet?";
                case "city": return "What city were you born in?";
                case "school": return "What was your primary school name?";
                case "mother": return "What is your mother's maiden name?";
                case "car": return "What was your first car model?";
                default: return questionKey;
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            try
            {
                string email = Session["ResetEmail"].ToString();
                string userAnswer = txtSecurityAnswer.Text.Trim().ToLower();

                if (string.IsNullOrEmpty(userAnswer))
                {
                    ShowMessage("Please enter your security answer.", "danger");
                    return;
                }

                if (VerifySecurityAnswer(email, userAnswer))
                {
                    Session["SecurityVerified"] = true;
                    Response.Redirect("~/ResetPassword.aspx");
                }
                else
                {
                    ShowMessage("Incorrect security answer. Please try again.", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred during verification.", "danger");
            }
        }

        private bool VerifySecurityAnswer(string email, string userAnswer)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT SecurityAnswer FROM UserRegistration WHERE LOWER(Email) = @Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();

                string storedAnswer = cmd.ExecuteScalar()?.ToString();
                return storedAnswer != null && storedAnswer.ToLower() == userAnswer.ToLower();
            }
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