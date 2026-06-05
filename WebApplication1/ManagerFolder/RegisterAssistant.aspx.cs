using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.ManagerFolder
{
    public partial class RegisterAssistant : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is authenticated and is a manager
                if (Session["IsAuthenticated"] == null || !(bool)Session["IsAuthenticated"] ||
                    Session["UserRole"]?.ToString() != "Manager")
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                lblMessage.Visible = false;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                ShowMessage("Please fix the validation errors above.", "warning");
                return;
            }

            string firstName = txtFirstName.Text.Trim();
            string lastName = txtLastName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string loginID = txtLoginID.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // Validate passwords match
            if (password != confirmPassword)
            {
                ShowMessage("Passwords do not match.", "danger");
                return;
            }

            // Validate password strength (optional)
            if (password.Length < 6)
            {
                ShowMessage("Password must be at least 6 characters long.", "warning");
                return;
            }

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    CreateNewAssistant(conn, firstName, lastName, email, loginID, password); // Renamed method
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"Error: {ex.Message}", "danger");
            }
        }

        private void CreateNewAssistant(SqlConnection conn, string firstName, string lastName, string email, string loginID, string password)
        {
            try
            {
                // Check if username already exists
                string checkUserQuery = "SELECT COUNT(*) FROM BidAdminAssistant WHERE SystemLoginID = @LoginID";
                using (SqlCommand checkCmd = new SqlCommand(checkUserQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@LoginID", loginID);
                    int userCount = (int)checkCmd.ExecuteScalar();

                    if (userCount > 0)
                    {
                        ShowMessage("This username is already taken. Please choose a different one.", "warning");
                        return;
                    }
                }

                // Check if email already exists
                string checkEmailQuery = "SELECT COUNT(*) FROM BidAdminAssistant WHERE EmailAddress = @Email";
                using (SqlCommand checkCmd = new SqlCommand(checkEmailQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int emailCount = (int)checkCmd.ExecuteScalar();

                    if (emailCount > 0)
                    {
                        ShowMessage("This email address is already registered.", "warning");
                        return;
                    }
                }

                // Generate new AssistantID
                string newAssistantID = GenerateNewAssistantID(conn);

                // Insert new assistant
                string insertQuery = @"INSERT INTO BidAdminAssistant 
                                    (AssistantID, FirstName, LastName, EmailAddress, SystemLoginID, Password)
                                    VALUES (@AssistantID, @FirstName, @LastName, @EmailAddress, @SystemLoginID, @Password)";

                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@AssistantID", newAssistantID);
                    cmd.Parameters.AddWithValue("@FirstName", firstName);
                    cmd.Parameters.AddWithValue("@LastName", lastName);
                    cmd.Parameters.AddWithValue("@EmailAddress", email);
                    cmd.Parameters.AddWithValue("@SystemLoginID", loginID);
                    cmd.Parameters.AddWithValue("@Password", password); // In production, hash this password

                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowMessage($"✅ Assistant registered successfully!<br>Assistant ID: <strong>{newAssistantID}</strong><br>Username: <strong>{loginID}</strong>", "success");
                        ClearForm();
                    }
                    else
                    {
                        ShowMessage("Failed to register assistant. Please try again.", "danger");
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                if (sqlEx.Number == 2627) // Unique constraint violation
                {
                    ShowMessage("This username or email is already registered.", "danger");
                }
                else
                {
                    ShowMessage($"Database error: {sqlEx.Message}", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"Error: {ex.Message}", "danger");
            }
        }

        private string GenerateNewAssistantID(SqlConnection conn)
        {
            // Get the maximum numeric AssistantID
            string getMaxID = @"SELECT ISNULL(MAX(CASE 
                        WHEN AssistantID NOT LIKE '%[^0-9]%' AND LEN(AssistantID) <= 9 
                        THEN CAST(AssistantID AS INT) 
                        ELSE 0 
                     END), 0) FROM BidAdminAssistant";

            using (SqlCommand cmdMax = new SqlCommand(getMaxID, conn))
            {
                int maxID = (int)cmdMax.ExecuteScalar();
                return (maxID + 1).ToString();
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type} alert-dismissible fade show";
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtLoginID.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}