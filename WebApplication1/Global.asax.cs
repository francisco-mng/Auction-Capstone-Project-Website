using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;
using System.IO;

namespace WebApplication1
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Create upload directory if it doesn't exist
            CreateUploadDirectory();

            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }

        /// <summary>
        /// Creates the Upload/ItemImages directory if it doesn't exist
        /// </summary>
        private void CreateUploadDirectory()
        {
            try
            {
                string uploadDir = HttpContext.Current.Server.MapPath("~/Upload/ItemImages/");

                // Create Upload folder if it doesn't exist
                string uploadRoot = HttpContext.Current.Server.MapPath("~/Upload/");
                if (!Directory.Exists(uploadRoot))
                {
                    Directory.CreateDirectory(uploadRoot);
                }

                // Create ItemImages subfolder
                if (!Directory.Exists(uploadDir))
                {
                    Directory.CreateDirectory(uploadDir);
                    System.Diagnostics.Debug.WriteLine("Upload directory created successfully: " + uploadDir);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error creating upload directory: " + ex.Message);
            }
        }

        void Application_Error(object sender, EventArgs e)
        {
            // Code that runs when an unhandled error occurs
            Exception exc = Server.GetLastError();
            System.Diagnostics.Debug.WriteLine("Application Error: " + exc.Message);
        }

        void Session_Start(object sender, EventArgs e)
        {
            // Code that runs when a new session is started
        }

        void Session_End(object sender, EventArgs e)
        {
            // Code that runs when a session ends
        }
    }
}