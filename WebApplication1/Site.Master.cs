using System;
using System.Diagnostics;
using System.Web;
using System.Web.UI;

namespace WebApplication1
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckLoginStatus();
            }
        }

        /// <summary>
        /// Checks if a user is logged in and sets visibility of UI elements accordingly.
        /// </summary>
        private void CheckLoginStatus()
        {
            bool isAuthenticated = Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"];

            if (isAuthenticated)
            {
                // Hide login/register links
                liLogin.Visible = false;
                liRegister.Visible = false;

                // Show logout and manage profile
                liLogout.Visible = true;
                liManageProfile.Visible = true;
                accountDivider.Visible = true;

                // Display welcome message
                string userName = Session["UserName"] != null
                    ? Session["UserName"].ToString()
                    : Session["UserEmail"]?.ToString() ?? "User";

                welcomeMsg.InnerText = $"Welcome, {userName}!";
                welcomeMsg.Visible = true;

                // Determine and apply role-based navigation
                string userRole = Session["UserRole"] != null
                    ? Session["UserRole"].ToString()
                    : "Bidder";

                SetRoleBasedNavigation(userRole);
            }
            else
            {
                // User not logged in
                liLogin.Visible = true;
                liRegister.Visible = true;
                liLogout.Visible = false;
                liManageProfile.Visible = false;
                accountDivider.Visible = false;
                welcomeMsg.Visible = false;

                // Hide all dashboards when logged out
                liManagerDashboard.Visible = false;
                liAssistantDashboard.Visible = false;
                liUserDashboard.Visible = false;
                liAdminPanel.Visible = false;
            }
        }

        /// <summary>
        /// Displays the correct navigation link depending on user role.
        /// </summary>
        private void SetRoleBasedNavigation(string userRole)
        {
            // Hide all dashboards by default
            liManagerDashboard.Visible = false;
            liAssistantDashboard.Visible = false;
            liUserDashboard.Visible = false;
            liAdminPanel.Visible = false;

            switch (userRole)
            {
                case "Manager":
                    liManagerDashboard.Visible = true;
                    break;

                case "Assistant":
                    liAssistantDashboard.Visible = true;
                    break;

                case "Admin":
                    liAdminPanel.Visible = true;
                    break;

                default:
                    // Default to user/bidder dashboard
                    liUserDashboard.Visible = true;
                    break;
            }
        }

        /// <summary>
        /// Debugging info for session variables.
        /// </summary>
        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Keep session state consistent before rendering
            CheckLoginStatus();

            // Debug output for development
            Debug.WriteLine("---- SESSION DEBUG ----");
            Debug.WriteLine($"IsAuthenticated: {Session["IsAuthenticated"]}");
            Debug.WriteLine($"UserEmail: {Session["UserEmail"]}");
            Debug.WriteLine($"UserName: {Session["UserName"]}");
            Debug.WriteLine($"UserRole: {Session["UserRole"]}");
        }
    }
}