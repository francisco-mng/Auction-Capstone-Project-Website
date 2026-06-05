using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.ManagerFolder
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

            if ((Session["UserRole"]?.ToString() ?? "") != "Manager")
            {
                // optional: show unauthorized message instead of redirect
                Response.Redirect("/Login.aspx");
                return;
            }
            // Set manager name label
            lblManagerName.Text = Session["UserName"]?.ToString() ?? "Manager";

        }
    }
}