using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace WebApplication1.AssistantFolder
{
    public partial class UploadPhotos : Page
    {
        int itemId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["ItemId"] == null)
                {
                    Response.Write("<script>alert('No item selected.');window.location='ListItems.aspx';</script>");
                    return;
                }

                itemId = Convert.ToInt32(Request.QueryString["ItemId"]);
                LoadItemDetails();
                LoadPhotos();
            }
            else
            {
                itemId = Convert.ToInt32(Request.QueryString["ItemId"]);
            }
        }

        private void LoadItemDetails()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT ItemName FROM WebsiteItemListings WHERE ItemId = @ItemId", con))
                {
                    cmd.Parameters.AddWithValue("@ItemId", itemId);
                    con.Open();
                    lblItemName.Text = cmd.ExecuteScalar()?.ToString() ?? "Unknown Item";
                }
            }
        }

        private void LoadPhotos()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT PhotoId, FileName, UploadedAt FROM WebsiteItemPhotos WHERE ItemId = @ItemId ORDER BY UploadedAt DESC";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@ItemId", itemId);
                    con.Open();
                    gvPhotos.DataSource = cmd.ExecuteReader();
                    gvPhotos.DataBind();
                }
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!fuPhoto.HasFile)
            {
                lblMessage.Text = "Please select a photo to upload.";
                lblMessage.CssClass = "alert alert-danger";
                lblMessage.Visible = true;
                return;
            }

            // Save file to server
            string uploadsFolder = Server.MapPath("~/UploadedPhotos/");
            if (!Directory.Exists(uploadsFolder))
                Directory.CreateDirectory(uploadsFolder);

            string fileName = Path.GetFileName(fuPhoto.FileName);
            string savePath = Path.Combine(uploadsFolder, fileName);
            fuPhoto.SaveAs(savePath);

            // Insert into database
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = @"INSERT INTO WebsiteItemPhotos (ItemId, FileName, FilePath, UploadedBy, UploadedAt)
                               VALUES (@ItemId, @FileName, @FilePath, @UploadedBy, GETDATE())";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@ItemId", itemId);
                    cmd.Parameters.AddWithValue("@FileName", fileName);
                    cmd.Parameters.AddWithValue("@FilePath", "~/UploadedPhotos/" + fileName);
                    cmd.Parameters.AddWithValue("@UploadedBy", Session["UserId"]);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Clear file input and reload photos
            fuPhoto.Attributes.Clear();
            LoadPhotos();

            lblMessage.Text = "Photo uploaded successfully!";
            lblMessage.CssClass = "alert alert-success";
            lblMessage.Visible = true;
        }
    }
}
