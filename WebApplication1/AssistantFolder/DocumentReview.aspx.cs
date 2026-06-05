using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.AssistantFolder
{
    public partial class DocumentReview : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDocuments();
            }
            else
            {
                // Check if this is a reject postback
                string eventTarget = Request["__EVENTTARGET"];
                if (eventTarget == "RejectDocument")
                {
                    if (!string.IsNullOrEmpty(hdnRejectUserId.Value) && !string.IsNullOrEmpty(hdnRejectionReason.Value))
                    {
                        int userId = Convert.ToInt32(hdnRejectUserId.Value);
                        string reason = hdnRejectionReason.Value;
                        RejectDocument(userId, reason);

                        // Clear hidden fields
                        hdnRejectUserId.Value = "";
                        hdnRejectionReason.Value = "";
                    }
                }
            }
        }

        private void LoadDocuments(string search = "", string status = "")
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string query = @"
                    SELECT 
                        ur.UserID, 
                        ur.Name, 
                        ur.Surname, 
                        ur.Email, 
                        ur.IDNumber,
                        ur.IDDocument,
                        ur.RegistrationDate,
                        COALESCE(dr.Status, 'Pending') as DocumentStatus,
                        dr.ReviewDate,
                        dr.ReviewNotes,
                        dr.ReviewedBy
                    FROM UserRegistration ur
                    LEFT JOIN DocumentReviews dr ON ur.UserID = dr.UserID
                    WHERE (@search = '' OR ur.Name LIKE @likeSearch OR ur.Surname LIKE @likeSearch OR ur.Email LIKE @likeSearch)
                    AND (@status = '' OR COALESCE(dr.Status, 'Pending') = @status)
                    ORDER BY ur.RegistrationDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@search", search);
                    cmd.Parameters.AddWithValue("@likeSearch", "%" + search + "%");
                    cmd.Parameters.AddWithValue("@status", status);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvDocuments.DataSource = dt;
                        gvDocuments.DataBind();
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDocuments(txtSearch.Text.Trim(), ddlStatus.SelectedValue);
        }

        protected void gvDocuments_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ApproveDoc")
            {
                ApproveDocument(userId);
            }
            // RejectDoc is handled via JavaScript and the postback in Page_Load
        }

        protected void gvDocuments_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string documentStatus = DataBinder.Eval(e.Row.DataItem, "DocumentStatus").ToString();

                switch (documentStatus)
                {
                    case "Pending":
                        e.Row.CssClass += " table-warning";
                        break;
                    case "Rejected":
                        e.Row.CssClass += " table-danger";
                        break;
                    case "Approved":
                        e.Row.CssClass += " table-success";
                        break;
                }
            }
        }

        private void ApproveDocument(int userId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    conn.Open();

                    // Check if record exists
                    string checkSql = "SELECT COUNT(*) FROM DocumentReviews WHERE UserID = @UserID";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@UserID", userId);
                    bool exists = (int)checkCmd.ExecuteScalar() > 0;

                    string sql;
                    if (exists)
                    {
                        // Update existing record
                        sql = @"UPDATE DocumentReviews 
                               SET Status = 'Approved', 
                                   ReviewNotes = 'ID document approved by assistant', 
                                   ReviewedBy = @ReviewedBy, 
                                   ReviewDate = GETDATE() 
                               WHERE UserID = @UserID";
                    }
                    else
                    {
                        // Insert new record
                        sql = @"INSERT INTO DocumentReviews (UserID, Status, ReviewNotes, ReviewedBy, ReviewDate)
                               VALUES (@UserID, 'Approved', 'ID document approved by assistant', @ReviewedBy, GETDATE())";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ReviewedBy", Session["UserName"] ?? "Assistant");

                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        // Create approval notification
                        CreateNotification(userId, "DocumentApproved",
                            "Your ID document has been APPROVED! You can now fully use the auction system including bidding and selling items.");

                        ShowMessage("Document approved successfully! User has been notified.", "success");
                    }
                    else
                    {
                        ShowMessage("Failed to approve document. Please try again.", "danger");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error approving document: " + ex.Message, "danger");
            }

            LoadDocuments(txtSearch.Text.Trim(), ddlStatus.SelectedValue);
        }

        private void RejectDocument(int userId, string reason)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    conn.Open();

                    // Check if record exists
                    string checkSql = "SELECT COUNT(*) FROM DocumentReviews WHERE UserID = @UserID";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@UserID", userId);
                    bool exists = (int)checkCmd.ExecuteScalar() > 0;

                    string sql;
                    if (exists)
                    {
                        // Update existing record
                        sql = @"UPDATE DocumentReviews 
                               SET Status = 'Rejected', 
                                   ReviewNotes = @ReviewNotes, 
                                   ReviewedBy = @ReviewedBy, 
                                   ReviewDate = GETDATE() 
                               WHERE UserID = @UserID";
                    }
                    else
                    {
                        // Insert new record
                        sql = @"INSERT INTO DocumentReviews (UserID, Status, ReviewNotes, ReviewedBy, ReviewDate)
                               VALUES (@UserID, 'Rejected', @ReviewNotes, @ReviewedBy, GETDATE())";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ReviewNotes", reason);
                    cmd.Parameters.AddWithValue("@ReviewedBy", Session["UserName"] ?? "Assistant");

                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        // Create rejection notification with clear instructions
                        string notificationMessage = $"Your ID document was REJECTED. " +
                                                   $"Reason: {reason}. " +
                                                   $"Please upload a new, correct document to continue using the auction system. " +
                                                   $"You can upload a new document from your profile page.";

                        CreateNotification(userId, "DocumentRejected", notificationMessage);

                        ShowMessage($"Document rejected successfully! User has been notified to upload a new document.", "success");
                    }
                    else
                    {
                        ShowMessage("Failed to reject document. Please try again.", "danger");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error rejecting document: " + ex.Message, "danger");
            }

            LoadDocuments(txtSearch.Text.Trim(), ddlStatus.SelectedValue);
        }

        private void CreateNotification(int userId, string type, string message)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
                {
                    string sql = @"INSERT INTO Notification 
                                  (UserID, UserType, NotificationType, RelatedItemType, Message, isRead, TimeCreated)
                                  VALUES (@UserID, 'Bidder', @Type, 'Document', @Message, 0, GETDATE())";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@Type", type);
                    cmd.Parameters.AddWithValue("@Message", message);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    // Log success
                    System.Diagnostics.Debug.WriteLine($"Notification created for user {userId}: {type}");
                }
            }
            catch (Exception ex)
            {
                // Log error but don't show to user
                System.Diagnostics.Debug.WriteLine("Notification creation error: " + ex.Message);
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type} mt-3";
            lblMessage.Visible = true;
        }
    }
}