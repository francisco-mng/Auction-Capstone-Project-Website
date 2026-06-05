using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

public class ImageHandler : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        string photoId = context.Request.QueryString["id"];
        if (string.IsNullOrEmpty(photoId))
        {
            context.Response.StatusCode = 404;
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT Content, ContentType FROM WebsiteItemPhotos WHERE PhotoID=@PhotoID";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@PhotoID", photoId);
                    con.Open();

                    using (SqlDataReader rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read() && rdr["Content"] != DBNull.Value && rdr["ContentType"] != DBNull.Value)
                        {
                            byte[] imageData = (byte[])rdr["Content"];
                            string contentType = rdr["ContentType"].ToString();

                            context.Response.ContentType = contentType;
                            context.Response.BinaryWrite(imageData);
                            return;
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading image: " + ex.Message);
        }

        context.Response.StatusCode = 404;
    }

    public bool IsReusable => false;
}
