using System;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Notifications : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblTest.Text = "Page loaded successfully at: " + DateTime.Now.ToString();

            // Check if user is logged in
            if (Session["UserID"] == null)
            {
                lblTest.Text = "Please log in to view notifications. Current UserID: " + (Session["UserID"] ?? "NULL");
            }
            else
            {
                lblTest.Text = "Logged in as UserID: " + Session["UserID"] + " - Ready to load notifications!";
            }
        }
    }
}