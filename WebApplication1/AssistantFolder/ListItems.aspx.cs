using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.AssistantFolder
{
    public partial class ListItems : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadItems();
            }
        }
        private void LoadItems()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM WebsiteItemListings ORDER BY ListedAt DESC", con))
                {
                    con.Open();
                    gvItems.DataSource = cmd.ExecuteReader();
                    gvItems.DataBind();
                }
            }
        }

        protected void gvItems_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int itemId = Convert.ToInt32(e.CommandArgument);
            string query = "";

            switch (e.CommandName)
            {
                case "MarkArrived":
                    query = "UPDATE WebsiteItemListings SET Status = 'Waiting for Photos' WHERE ItemId = @ItemId";
                    break;

                case "UploadPhotos":
                    // Redirect to UploadPhotos.aspx with ItemId in query string
                    Response.Redirect($"UploadPhotos.aspx?ItemId={itemId}");
                    return;

                case "Approve":
                    query = "UPDATE WebsiteItemListings SET Status = 'Approved', ApprovedBy = @AssistantId, ApprovedAt = GETDATE() WHERE ItemId = @ItemId";
                    break;
            }

            if (!string.IsNullOrEmpty(query))
            {
                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ItemId", itemId);
                        if (e.CommandName == "Approve")
                            cmd.Parameters.AddWithValue("@AssistantId", Session["UserId"]);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                LoadItems(); // Refresh GridView
            }
        }
    }
}