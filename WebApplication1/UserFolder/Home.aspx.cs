using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.UserFolder
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Session["IsAuthenticated"] is bool isAuth) || !isAuth)
            {
                Response.Redirect("/Login.aspx");
                return;
            }
            else
            {
                // Show personalized welcome message
                if (Session["WelcomeMessage"] != null)
                {
                    lblUserName.Text = Session["WelcomeMessage"].ToString();
                }
                else
                {
                    // Fallback to old behavior
                    lblUserName.Text = Session["UserName"]?.ToString() ?? "User";
                }
            }

            if ((Session["UserRole"]?.ToString() ?? "") != "Bidder")
            {
                Response.Redirect("/Login.aspx");
                return;
            }
        }
    }
}
