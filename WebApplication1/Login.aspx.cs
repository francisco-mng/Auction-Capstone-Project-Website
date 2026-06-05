using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;

                // Redirect if already authenticated
                if (Session["IsAuthenticated"] is bool isAuth && isAuth && Session["UserRole"] != null)
                {
                    RedirectToHomePage(Session["UserRole"]?.ToString());
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblMessage.Visible = false;

            // Remove any existing error highlighting
            ClearErrorHighlighting();

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(email) && string.IsNullOrWhiteSpace(password))
            {
                ShowMessage("Please enter both email and password.", "danger", "both");
                return;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                ShowMessage("Email is required", "danger", "email");
                return;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                ShowMessage("Password is required", "danger", "password");
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["AuctionDB"]?.ConnectionString;
            if (string.IsNullOrEmpty(connectionString))
            {
                ShowMessage("System error. Please try again.", "danger", "");
                return;
            }

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Check if email exists first
                    var emailCheck = CheckEmailExists(email, connection);

                    if (!emailCheck.exists)
                    {
                        ShowMessage("Email not found", "danger", "email");
                        return;
                    }

                    // Now authenticate with password
                    var auth = AuthenticateUser(email, password, connection);

                    if (!auth.success)
                    {
                        ShowMessage("Invalid password", "danger", "password");
                        return;
                    }

                    // Set session values and redirect on success
                    Session["UserEmail"] = email;
                    Session["UserRole"] = auth.role;
                    Session["IsAuthenticated"] = true;
                    Session["UserName"] = auth.name;
                    Session["UserId"] = auth.userId;

                    // Create personalized welcome message
                    string welcomeMessage = GetWelcomeMessage(auth.role, auth.name);
                    Session["WelcomeMessage"] = welcomeMessage;

                    // Clear the form
                    txtEmail.Text = "";
                    txtPassword.Text = "";

                    // Redirect - ONLY on successful authentication
                    Response.Redirect(GetRedirectUrl(auth.role), false);
                }
            }
            catch (SqlException)
            {
                ShowMessage("System error. Please try again.", "danger", "");
            }
            catch (Exception)
            {
                ShowMessage("An unexpected error occurred.", "danger", "");
            }
        }

        // Method to create personalized welcome message (C# 7.3 compatible)
        private string GetWelcomeMessage(string role, string name)
        {
            string roleDisplay;

            switch (role)
            {
                case "Bidder":
                    roleDisplay = "Bidder";
                    break;
                case "Manager":
                    roleDisplay = "Manager";
                    break;
                case "Assistant":
                    roleDisplay = "Assistant";
                    break;
                default:
                    roleDisplay = "User";
                    break;
            }

            // If name is empty, use role only
            if (string.IsNullOrEmpty(name) || name == role)
            {
                return $"Welcome back, {roleDisplay}!";
            }
            else
            {
                return $"Welcome back, {roleDisplay} {name}!";
            }
        }

        // Updated ShowMessage method with field highlighting
        private void ShowMessage(string message, string type, string fieldType)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert-message alert-{type}";
            lblMessage.Visible = true;

            // Register script to highlight the specific field
            if (!string.IsNullOrEmpty(fieldType))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "HighlightField",
                    $"highlightErrorField('{fieldType}');", true);
            }
        }

        // Method to clear error highlighting
        private void ClearErrorHighlighting()
        {
            emailGroup.Attributes["class"] = "form-group";
            passwordGroup.Attributes["class"] = "form-group";
        }

        private string GetRedirectUrl(string userRole)
        {
            switch (userRole)
            {
                case "Manager":
                    return "~/ManagerFolder/Home.aspx";
                case "Assistant":
                    return "~/AssistantFolder/Home.aspx";
                default:
                    return "~/UserFolder/Home.aspx";
            }
        }

        private void RedirectToHomePage(string userRole)
        {
            Response.Redirect(GetRedirectUrl(userRole), false);
        }

        // NEW METHOD: Check if email exists in any table
        private (bool exists, string userType) CheckEmailExists(string email, SqlConnection connection)
        {
            // Check all tables for the email
            string[] queries = {
                "SELECT 'Bidder' as UserType FROM UserRegistration WHERE Email = @Email",
                "SELECT 'Manager' as UserType FROM BidManager WHERE Email = @Email",
                "SELECT 'Assistant' as UserType FROM BidAdminAssistant WHERE EmailAddress = @Email"
            };

            foreach (string query in queries)
            {
                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@Email", email);

                    using (var rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            string userType = rdr["UserType"].ToString();
                            return (true, userType);
                        }
                    }
                }
            }

            return (false, null);
        }

        // Authenticate user across all tables
        private (bool success, string role, string name, string userId) AuthenticateUser(string email, string enteredPassword, SqlConnection connection)
        {
            var tables = new[]
            {
                new { Table="UserRegistration", EmailColumn="Email", Role="Bidder", HasNameColumns=1, IdColumn="UserId", PasswordColumn="Password" },
                new { Table="BidManager", EmailColumn="Email", Role="Manager", HasNameColumns=2, IdColumn="ManagerID", PasswordColumn="SystemLoginID" },
                new { Table="BidAdminAssistant", EmailColumn="EmailAddress", Role="Assistant", HasNameColumns=2, IdColumn="AssistantID", PasswordColumn="SystemLoginID" }
            };

            foreach (var t in tables)
            {
                string sql = t.HasNameColumns == 1
                    ? $"SELECT {t.IdColumn}, {t.PasswordColumn}, Name FROM {t.Table} WHERE {t.EmailColumn}=@Email"
                    : $"SELECT {t.IdColumn}, {t.PasswordColumn}, FirstName, LastName FROM {t.Table} WHERE {t.EmailColumn}=@Email";

                using (SqlCommand cmd = new SqlCommand(sql, connection))
                {
                    cmd.Parameters.AddWithValue("@Email", email);

                    using (var rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            string storedValue = rdr[t.PasswordColumn]?.ToString().Trim() ?? string.Empty;
                            string entered = enteredPassword.Trim();

                            bool isValid = false;

                            if (t.Role == "Bidder")
                            {
                                // Users: hashed passwords
                                isValid = VerifyPasswordAgainstStored(entered, storedValue);
                            }
                            else
                            {
                                // Managers and Assistants: authenticate using SystemLoginID (plain text)
                                isValid = storedValue.Equals(entered, StringComparison.OrdinalIgnoreCase);
                            }

                            if (isValid)
                            {
                                string displayName = t.HasNameColumns == 1
                                    ? rdr["Name"].ToString()
                                    : (rdr["FirstName"].ToString() + " " + rdr["LastName"].ToString()).Trim();

                                string userId = rdr[t.IdColumn].ToString();
                                return (true, t.Role, displayName, userId);
                            }
                        }
                    }
                }
            }

            return (false, null, null, null);
        }

        private bool VerifyPasswordAgainstStored(string plainPassword, string stored)
        {
            if (string.IsNullOrEmpty(stored))
                return false;

            byte[] sha256Bytes = ComputeHashBytes(plainPassword, SHA256.Create());
            byte[] sha1Bytes = ComputeHashBytes(plainPassword, SHA1.Create());

            string sha256Base64 = Convert.ToBase64String(sha256Bytes);
            string sha256HexLower = BytesToHexLower(sha256Bytes);
            string sha1Base64 = Convert.ToBase64String(sha1Bytes);
            string sha1HexLower = BytesToHexLower(sha1Bytes);

            string s = stored.Trim();

            return s == sha256Base64 || s.Equals(sha256HexLower, StringComparison.OrdinalIgnoreCase)
                || s == sha1Base64 || s.Equals(sha1HexLower, StringComparison.OrdinalIgnoreCase)
                || s == plainPassword; // fallback
        }

        private static byte[] ComputeHashBytes(string input, HashAlgorithm algo)
        {
            using (algo) return algo.ComputeHash(Encoding.UTF8.GetBytes(input));
        }

        private static string BytesToHexLower(byte[] bytes)
        {
            var sb = new StringBuilder(bytes.Length * 2);
            foreach (byte b in bytes) sb.Append(b.ToString("x2"));
            return sb.ToString();
        }
    }
}