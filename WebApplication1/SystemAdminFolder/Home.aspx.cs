using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.SystemAdminFolder
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if logged in and user is a System Admin
            if (Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"] || Session["Role"].ToString() != "System Administrator")
            {
                Response.Redirect("~/Login.aspx");
            }
        }
    }
}