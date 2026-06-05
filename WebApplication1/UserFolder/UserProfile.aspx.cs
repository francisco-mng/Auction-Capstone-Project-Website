using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace WebApplication1.UserFolder
{
    public partial class UserProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["IsAuthenticated"] == null || !(bool)Session["IsAuthenticated"])
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT Name, Surname, Email, PhoneNumber, IDNumber, Address, RegistrationDate 
                    FROM UserRegistration 
                    WHERE UserID = @UserId";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtFirstName.Text = reader["Name"].ToString();
                            txtLastName.Text = reader["Surname"].ToString();
                            txtEmail.Text = reader["Email"].ToString();
                            txtPhone.Text = reader["PhoneNumber"].ToString();
                            txtIDNumber.Text = reader["IDNumber"].ToString();
                            txtAddress.Text = reader["Address"].ToString();
                            txtRegistrationDate.Text = Convert.ToDateTime(reader["RegistrationDate"]).ToString("yyyy-MM-dd");
                        }
                    }
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            string firstName = txtFirstName.Text.Trim();
            string lastName = txtLastName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();

            if (string.IsNullOrEmpty(firstName) || string.IsNullOrEmpty(lastName))
            {
                ShowMessage("First name and last name are required.", "danger");
                return;
            }

            if (UpdateUserProfile(firstName, lastName, phone, address))
            {
                // Update session with new name
                Session["UserName"] = firstName + " " + lastName;
                ShowMessage("Profile updated successfully!", "success");
            }
            else
            {
                ShowMessage("Error updating profile. Please try again.", "danger");
            }
        }

        private bool UpdateUserProfile(string firstName, string lastName, string phone, string address)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    UPDATE UserRegistration 
                    SET Name = @FirstName, Surname = @LastName, PhoneNumber = @Phone, Address = @Address 
                    WHERE UserID = @UserId";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FirstName", firstName);
                    cmd.Parameters.AddWithValue("@LastName", lastName);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@UserId", userId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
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