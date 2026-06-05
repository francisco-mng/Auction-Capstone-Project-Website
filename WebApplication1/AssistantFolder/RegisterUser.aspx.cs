using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.AssistantFolder
{
    public partial class UserRegistration : Page
    {
        private const int MaxUploadBytes = 5 * 1024 * 1024;
        private static readonly string[] AllowedExtensions = { ".pdf", ".jpg", ".jpeg", ".png", ".ppt", ".pptx" };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Restrict access to assistants
            if (Session["UserRole"]?.ToString() != "Assistant")
            {
                Response.Redirect("~/AccessDenied.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // Clear previous message
                lblMessage.Visible = false;

                // Validate page - this will trigger all validation controls
                Page.Validate();

                if (!Page.IsValid)
                {
                    // Show general validation message
                    ShowMessage("Please correct the errors highlighted below.", "danger");
                    return;
                }

                // If we get here, ALL VALIDATION PASSED
                string firstName = txtFirstName.Text.Trim();
                string lastName = txtLastName.Text.Trim();
                string idNumber = txtIDNumber.Text.Trim();
                string email = txtEmail.Text.Trim().ToLower();
                string address = txtAddress.Text.Trim();
                string contact = txtContact.Text.Trim();
                string password = txtPassword.Text;
                string securityQuestion = ddlSecurityQuestion.SelectedValue;
                string securityAnswer = txtSecurityAnswer.Text.Trim();

                string filePath = SaveUploadedFile();
                if (filePath == null) return;

                string hashedPassword = HashPassword(password);
                string connStr = ConfigurationManager.ConnectionStrings["AuctionDB"]?.ConnectionString;

                if (string.IsNullOrEmpty(connStr))
                {
                    ShowMessage("Database connection string not found in Web.config", "danger");
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    if (EmailExists(conn, email))
                    {
                        ShowMessage("This email address is already registered.", "danger");
                        return;
                    }

                    if (IDNumberExists(conn, idNumber))
                    {
                        ShowMessage("This ID number is already registered.", "danger");
                        return;
                    }

                    if (InsertUser(conn, firstName, lastName, email, hashedPassword, idNumber, filePath, contact, address, securityQuestion, securityAnswer))
                    {
                        ShowMessage("Registration successful! You can now login.", "success");
                        ClearForm();

                        // Clear stored data and redirect - THIS IS THE IMPORTANT PART
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "clearAndRedirect",
                            "clearStoredFormData(); setTimeout(function() { window.location.href = 'Login.aspx'; }, 3000);", true);
                    }
                    else
                    {
                        ShowMessage("Registration failed. Please try again.", "danger");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred: " + ex.Message, "danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Clear stored data when canceling
            ScriptManager.RegisterStartupScript(this, this.GetType(), "clearStorage",
                "clearStoredFormData();", true);
            Response.Redirect("~/Login.aspx");
        }

        // VALIDATION METHODS
        protected void ValidateFirstName(object source, ServerValidateEventArgs args)
        {
            args.IsValid = IsValidName(args.Value);
        }

        protected void ValidateLastName(object source, ServerValidateEventArgs args)
        {
            args.IsValid = IsValidName(args.Value);
        }

        protected void ValidateIDNumber(object source, ServerValidateEventArgs args)
        {
            args.IsValid = IsValidSAID(args.Value);
        }

        protected void ValidatePhoneNumber(object source, ServerValidateEventArgs args)
        {
            args.IsValid = IsValidSAPhoneNumber(args.Value);
        }

        protected void ValidatePassword(object source, ServerValidateEventArgs args)
        {
            args.IsValid = args.Value.Length >= 8;
        }

        protected void ValidateFileUpload(object source, ServerValidateEventArgs args)
        {
            args.IsValid = fuIDDocument.HasFile;
        }

        protected void ValidateTerms(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms.Checked;
        }

        private bool IsValidName(string name)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim().Length < 2 || name.Length > 50)
                return false;

            return Regex.IsMatch(name, @"^[a-zA-Z\s\-'']+$");
        }

        private bool IsValidSAID(string idNumber)
        {
            if (string.IsNullOrWhiteSpace(idNumber) || idNumber.Length != 13 || !long.TryParse(idNumber, out _))
                return false;

            string birthDate = idNumber.Substring(0, 6);
            return DateTime.TryParseExact(birthDate, "yyMMdd", null, System.Globalization.DateTimeStyles.None, out _);
        }

        private bool IsValidSAPhoneNumber(string phone)
        {
            if (string.IsNullOrWhiteSpace(phone)) return false;
            string cleanPhone = Regex.Replace(phone, @"[\s\-\(\)]", "");
            return Regex.IsMatch(cleanPhone, @"^(\+27|0)[1-9][0-9]{8}$");
        }

        // FILE UPLOAD
        private string SaveUploadedFile()
        {
            if (!fuIDDocument.HasFile)
            {
                ShowMessage("Please upload an ID document.", "danger");
                return null;
            }

            try
            {
                string fileName = Path.GetFileName(fuIDDocument.FileName);
                string extension = Path.GetExtension(fileName).ToLowerInvariant();

                if (Array.IndexOf(AllowedExtensions, extension) < 0)
                {
                    ShowMessage("Invalid file type. Allowed: PDF, JPG, PNG, PPT, PPTX.", "danger");
                    return null;
                }

                if (fuIDDocument.PostedFile.ContentLength > MaxUploadBytes)
                {
                    ShowMessage("File too large. Maximum allowed size is 5 MB.", "danger");
                    return null;
                }

                string virtualFolder = "~/Uploads/IDDocuments/";
                string uniqueName = $"{DateTime.Now:yyyyMMddHHmmss}_{Guid.NewGuid():N}{extension}";
                string filePath = virtualFolder + uniqueName;
                string serverPath = Server.MapPath(filePath);

                Directory.CreateDirectory(Path.GetDirectoryName(serverPath));
                fuIDDocument.SaveAs(serverPath);
                return filePath;
            }
            catch (Exception)
            {
                ShowMessage("Error uploading file. Please try again.", "danger");
                return null;
            }
        }

        // DATABASE METHODS
        private bool EmailExists(SqlConnection conn, string email)
        {
            string query = "SELECT COUNT(*) FROM UserRegistration WHERE Email = @Email";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        private bool IDNumberExists(SqlConnection conn, string idNumber)
        {
            string query = "SELECT COUNT(*) FROM UserRegistration WHERE IDNumber = @IDNumber";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@IDNumber", idNumber);
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        private bool InsertUser(SqlConnection conn, string firstName, string lastName, string email,
                              string hashedPassword, string idNumber, string filePath, string contact,
                              string address, string securityQuestion, string securityAnswer)
        {
            string insertQuery = @"INSERT INTO UserRegistration 
                (Name, Surname, Email, Password, IDNumber, IDDocument, PhoneNumber, Address, AcceptTerms, RegistrationDate, SecurityQuestion, SecurityAnswer)
                VALUES (@Name, @Surname, @Email, @Password, @IDNumber, @IDDocument, @PhoneNumber, @Address, @AcceptTerms, @RegistrationDate, @SecurityQuestion, @SecurityAnswer)";

            using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
            {
                cmd.Parameters.AddWithValue("@Name", firstName);
                cmd.Parameters.AddWithValue("@Surname", lastName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);
                cmd.Parameters.AddWithValue("@IDNumber", idNumber);
                cmd.Parameters.AddWithValue("@IDDocument", filePath);
                cmd.Parameters.AddWithValue("@PhoneNumber", contact);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@AcceptTerms", true);
                cmd.Parameters.AddWithValue("@RegistrationDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@SecurityQuestion", securityQuestion);
                cmd.Parameters.AddWithValue("@SecurityAnswer", securityAnswer.ToLower());

                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // UTILITY METHODS
        private void ClearForm()
        {
            txtFirstName.Text = txtLastName.Text = txtIDNumber.Text = txtEmail.Text = txtContact.Text =
            txtAddress.Text = txtPassword.Text = txtConfirmPassword.Text = txtSecurityAnswer.Text = "";
            ddlSecurityQuestion.SelectedIndex = 0;
            chkTerms.Checked = false;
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

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type} alert-dismissible fade show";
            lblMessage.Visible = true;
        }
    }
}
