using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace WebApplication1.UserFolder
{
    public partial class Notifications : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }
                LoadNotifications();
            }
        }

        private void LoadNotifications()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                string filter = ddlFilter.SelectedValue;

                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    // Handle NULL values by using ISNULL
                    string sql = @"SELECT NotificationID, Message, ISNULL(isRead, 0) as IsRead, TimeCreated, NotificationType
                                  FROM Notification 
                                  WHERE UserID = @UserID";

                    if (filter == "Unread")
                    {
                        sql += " AND (isRead = 0 OR isRead IS NULL)";
                    }
                    else if (filter == "Document")
                    {
                        sql += " AND NotificationType IN ('DocumentRejected', 'DocumentApproved', 'DocumentReminder')";
                    }

                    sql += " ORDER BY TimeCreated DESC";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        gvNotifications.DataSource = dt;
                        gvNotifications.DataBind();
                        lblNoNotifications.Visible = false;
                    }
                    else
                    {
                        gvNotifications.DataSource = null;
                        gvNotifications.DataBind();
                        lblNoNotifications.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblNoNotifications.Text = "Error loading notifications: " + ex.Message;
                lblNoNotifications.CssClass = "alert alert-danger";
                lblNoNotifications.Visible = true;
            }
        }

        // Helper method to safely get read status as string
        public string GetReadStatus(object isReadValue)
        {
            if (isReadValue == null || isReadValue == DBNull.Value)
                return "No";

            try
            {
                bool isRead = Convert.ToBoolean(isReadValue);
                return isRead ? "Yes" : "No";
            }
            catch
            {
                return "No";
            }
        }

        // Helper method to safely check if notification is read
        public bool IsNotificationRead(object isReadValue)
        {
            if (isReadValue == null || isReadValue == DBNull.Value)
                return false;

            try
            {
                return Convert.ToBoolean(isReadValue);
            }
            catch
            {
                return false;
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadNotifications();
        }

        protected void gvNotifications_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MarkRead")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);
                MarkAsRead(notificationId);
                LoadNotifications();
            }
        }

        protected void btnMarkAllRead_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            MarkAllAsRead(userId);
            LoadNotifications();
        }

        private void MarkAsRead(int notificationId)
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "UPDATE Notification SET isRead = 1 WHERE NotificationID = @NotificationID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@NotificationID", notificationId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void MarkAllAsRead(int userId)
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "UPDATE Notification SET isRead = 1 WHERE UserID = @UserID AND (isRead = 0 OR isRead IS NULL)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}