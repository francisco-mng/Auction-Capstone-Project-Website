using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1
{
    public partial class StaffSelfRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;
                ShowRoleSelection();
            }
        }

        private void ShowRoleSelection()
        {
            roleSelection.Visible = true;
            registrationForm.Visible = false;
        }

        private void ShowRegistrationForm(string role)
        {
            roleSelection.Visible = false;
            registrationForm.Visible = true;
            hdnRegistrationType.Value = role;

            if (role == "manager")
            {
                pageTitle.InnerText = "Manager Registration";
                pageDescription.InnerText = "Register as a Bid Manager";
                btnRegister.Text = "Register as Manager";
            }
            else
            {
                pageTitle.InnerText = "Assistant Registration";
                pageDescription.InnerText = "Register as a Bid Assistant";
                btnRegister.Text = "Register as Assistant";
            }
        }

        protected void btnSelectManager_Click(object sender, EventArgs e)
        {
            ShowRegistrationForm("manager");
        }

        protected void btnSelectAssistant_Click(object sender, EventArgs e)
        {
            ShowRegistrationForm("assistant");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            ShowRoleSelection();
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // 🆕 SIMPLE DATABASE CONNECTION TEST
                string connStr = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    ShowMessage("✅ Database connection successful!", "success");

                    // 🆕 SIMPLE TEST INSERT
                    string testQuery = "INSERT INTO BidManager (ManagerID, FirstName, LastName, SystemLoginID, Password, Email) VALUES ('999', 'Test', 'User', 'testuser', 'testpass', 'test@test.com')";
                    SqlCommand testCmd = new SqlCommand(testQuery, conn);
                    int rows = testCmd.ExecuteNonQuery();

                    ShowMessage($"✅ Test insert successful! Rows affected: {rows}", "success");

                    // 🆕 VERIFY THE INSERT
                    string verifyQuery = "SELECT COUNT(*) FROM BidManager WHERE ManagerID = '999'";
                    SqlCommand verifyCmd = new SqlCommand(verifyQuery, conn);
                    int count = (int)verifyCmd.ExecuteScalar();

                    ShowMessage($"✅ Verification: Found {count} test record in database", "success");
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"❌ Database error: {ex.Message}", "danger");
            }
        }

        private void RegisterManager(SqlConnection conn, string firstName, string lastName, string email, string loginID, string password)
        {
            try
            {
                // Get the maximum numeric ManagerID (ignore SA ID numbers)
                string getMaxID = @"SELECT ISNULL(MAX(CASE 
                            WHEN ManagerID NOT LIKE '%[^0-9]%' AND LEN(ManagerID) <= 9 
                            THEN CAST(ManagerID AS INT) 
                            ELSE 0 
                         END), 0) FROM BidManager";
                SqlCommand cmdMax = new SqlCommand(getMaxID, conn);
                int maxID = (int)cmdMax.ExecuteScalar();
                string newManagerID = (maxID + 1).ToString();

                string query = @"INSERT INTO BidManager (ManagerID, FirstName, LastName, SystemLoginID, Password, Email)
                        VALUES (@ManagerID, @FirstName, @LastName, @SystemLoginID, @Password, @Email)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ManagerID", newManagerID);
                cmd.Parameters.AddWithValue("@FirstName", firstName);
                cmd.Parameters.AddWithValue("@LastName", lastName);
                cmd.Parameters.AddWithValue("@SystemLoginID", loginID);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@Email", email);

                cmd.ExecuteNonQuery();
                ShowMessage($"✅ Manager registered successfully! Your Manager ID: {newManagerID}", "success");
                ClearForm();
            }
            catch (SqlException sqlEx)
            {
                if (sqlEx.Number == 2627) // Unique constraint violation
                {
                    ShowMessage("❌ This username or email is already registered.", "danger");
                }
                else
                {
                    ShowMessage($"❌ Database error: {sqlEx.Message}", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"❌ Error: {ex.Message}", "danger");
            }
        }

        private void RegisterAssistant(SqlConnection conn, string firstName, string lastName, string email, string contact, string loginID, string password)
        {
            try
            {
                // Get the maximum numeric AssistantID
                string getMaxID = @"SELECT ISNULL(MAX(CASE 
                            WHEN AssistantID NOT LIKE '%[^0-9]%' AND LEN(AssistantID) <= 9 
                            THEN CAST(AssistantID AS INT) 
                            ELSE 0 
                         END), 0) FROM BidAdminAssistant";
                SqlCommand cmdMax = new SqlCommand(getMaxID, conn);
                int maxID = (int)cmdMax.ExecuteScalar();
                string newAssistantID = (maxID + 1).ToString();

                string query = @"INSERT INTO BidAdminAssistant (AssistantID, FirstName, LastName, EmailAddress, SystemLoginID, Password)
                        VALUES (@AssistantID, @FirstName, @LastName, @EmailAddress, @SystemLoginID, @Password)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@AssistantID", newAssistantID);
                cmd.Parameters.AddWithValue("@FirstName", firstName);
                cmd.Parameters.AddWithValue("@LastName", lastName);
                cmd.Parameters.AddWithValue("@EmailAddress", email);
                cmd.Parameters.AddWithValue("@SystemLoginID", loginID);
                cmd.Parameters.AddWithValue("@Password", password);

                cmd.ExecuteNonQuery();
                ShowMessage($"✅ Assistant registered successfully! Your Assistant ID: {newAssistantID}", "success");
                ClearForm();
            }
            catch (SqlException sqlEx)
            {
                if (sqlEx.Number == 2627) // Unique constraint violation
                {
                    ShowMessage("❌ This username or email is already registered.", "danger");
                }
                else
                {
                    ShowMessage($"❌ Database error: {sqlEx.Message}", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"❌ Error: {ex.Message}", "danger");
            }
        }
        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type}";
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtContact.Text = "";
            txtLoginID.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}