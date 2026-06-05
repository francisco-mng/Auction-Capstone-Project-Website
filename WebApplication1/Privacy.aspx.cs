using System;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Privacy : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Store the referring page in session
                if (Request.UrlReferrer != null)
                {
                    Session["ReturnUrl"] = Request.UrlReferrer.ToString();
                }
                else
                {
                    // Default to home if no referrer
                    Session["ReturnUrl"] = "~/Default.aspx";
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            string returnUrl = Session["ReturnUrl"]?.ToString() ?? "~/Default.aspx";
            Response.Redirect(returnUrl);
        }
    }
}