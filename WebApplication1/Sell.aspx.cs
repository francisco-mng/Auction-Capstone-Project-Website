using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Sell : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is authenticated
                if (Session["IsAuthenticated"] == null || !(bool)Session["IsAuthenticated"])
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                lblMessage.Text = "Please log in to list items.";
                lblMessage.CssClass = "text-danger";
                return;
            }

            try
            {
                int itemId = InsertItemListing();

                if (itemId > 0)
                {
                    // Save uploaded images
                    SaveItemImages(itemId);

                    lblMessage.Text = "Item submitted successfully for approval!";
                    lblMessage.CssClass = "text-success";

                    // Clear form
                    ClearForm();
                }
                else
                {
                    lblMessage.Text = "Error submitting item. Please try again.";
                    lblMessage.CssClass = "text-danger";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.CssClass = "text-danger";
            }
        }

        private int InsertItemListing()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"INSERT INTO WebsiteItemListings 
                              (ItemName, Description, StartingPrice, SellerID, Status, CreatedAt) 
                              OUTPUT INSERTED.ItemID 
                              VALUES (@ItemName, @Description, @StartingPrice, @SellerID, 'Pending', @CreatedAt)";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@ItemName", txtItemName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@StartingPrice", decimal.Parse(txtStartingPrice.Text));
                    cmd.Parameters.AddWithValue("@SellerID", Session["UserID"]);
                    cmd.Parameters.AddWithValue("@CreatedAt", DateTime.Now);

                    con.Open();
                    return (int)cmd.ExecuteScalar();
                }
            }
        }

        private void SaveItemImages(int itemId)
        {
            if (!fileUploadImages.HasFiles)
                return;

            // Create directory if it doesn't exist
            string uploadDir = Server.MapPath("~/Upload/ItemImages/");
            if (!Directory.Exists(uploadDir))
                Directory.CreateDirectory(uploadDir);

            foreach (HttpPostedFile file in fileUploadImages.PostedFiles)
            {
                if (file.ContentLength > 0 && file.ContentLength <= 10 * 1024 * 1024) // Max 10MB
                {
                    string fileExtension = Path.GetExtension(file.FileName).ToLower();
                    string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp" };

                    if (Array.IndexOf(allowedExtensions, fileExtension) >= 0)
                    {
                        // Generate unique filename automatically
                        string fileName = Guid.NewGuid().ToString() + fileExtension;
                        string filePath = Path.Combine(uploadDir, fileName);

                        // Save file to server
                        file.SaveAs(filePath);

                        // Save image info to database automatically
                        SaveImageToDatabase(itemId, fileName, file.FileName);
                    }
                }
            }
        }

        private void SaveImageToDatabase(int itemId, string fileName, string originalName)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"
                    INSERT INTO WebsiteItemPhotos 
                    (ItemId, FileName, FilePath, UploadedBy, UploadedAt) 
                    VALUES 
                    (@ItemId, @FileName, @FilePath, @UploadedBy, @UploadedAt)";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    // Store relative path for web access
                    string relativePath = "~/Upload/ItemImages/" + fileName;

                    cmd.Parameters.AddWithValue("@ItemId", itemId);
                    cmd.Parameters.AddWithValue("@FileName", originalName);
                    cmd.Parameters.AddWithValue("@FilePath", relativePath);
                    cmd.Parameters.AddWithValue("@UploadedBy", Session["UserID"]);
                    cmd.Parameters.AddWithValue("@UploadedAt", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }

        private void ClearForm()
        {
            txtItemName.Text = "";
            txtDescription.Text = "";
            txtStartingPrice.Text = "";
        }
    }
}