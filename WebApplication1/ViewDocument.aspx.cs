using System;
using System.IO;
using System.Web;
using System.Web.UI;

namespace WebApplication1
{
    public partial class ViewDocument : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string filePath = Request.QueryString["file"];
                if (!string.IsNullOrEmpty(filePath))
                {
                    ShowDocument(filePath);
                }
                else
                {
                    ShowError("No document specified.");
                }
            }
        }

        private void ShowDocument(string virtualPath)
        {
            try
            {
                string physicalPath = Server.MapPath(virtualPath);

                if (!File.Exists(physicalPath))
                {
                    ShowError("Document not found.");
                    return;
                }

                string extension = Path.GetExtension(physicalPath).ToLower();
                hlDownload.NavigateUrl = ResolveUrl(virtualPath);

                if (extension == ".pdf")
                {
                    pdfViewer.Visible = true;
                    pdfFrame.Attributes["src"] = ResolveUrl(virtualPath);
                }
                else if (extension == ".jpg" || extension == ".jpeg" || extension == ".png" || extension == ".gif")
                {
                    imageViewer.Visible = true;
                    imgDocument.ImageUrl = ResolveUrl(virtualPath);
                }
                else
                {
                    ShowError("This document format cannot be previewed. Use the download button.");
                    hlDownload.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
        }
    }
}