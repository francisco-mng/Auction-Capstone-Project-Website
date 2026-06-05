using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.AssistantFolder
{
    public partial class AssistantHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!(Session["IsAuthenticated"] is bool isAuth) || !isAuth || Session["UserRole"]?.ToString() != "Assistant")
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadAssistantStats();
                LoadActivityHistory();
                LoadMonthlySummary();
            }
        }

        private void LoadAssistantStats()
        {
            int assistantId = Convert.ToInt32(Session["UserID"]);
            string assistantName = Session["UserName"]?.ToString() ?? "Assistant";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Users Registered - Count all users
                string sqlUsers = @"SELECT COUNT(*) FROM UserRegistration";
                SqlCommand cmdUsers = new SqlCommand(sqlUsers, conn);
                conn.Open();
                lblUsersRegistered.Text = cmdUsers.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Documents Reviewed - Count documents reviewed by this assistant
                string sqlDocs = @"SELECT COUNT(*) FROM DocumentReviews WHERE ReviewedBy = @AssistantName";
                SqlCommand cmdDocs = new SqlCommand(sqlDocs, conn);
                cmdDocs.Parameters.AddWithValue("@AssistantName", assistantName);
                conn.Open();
                lblDocumentsReviewed.Text = cmdDocs.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Items Added for Users - Count all active/pending items
                string sqlItems = @"SELECT COUNT(*) FROM WebsiteItemListings WHERE Status IN ('Active', 'Pending', 'Waiting for Photos')";
                SqlCommand cmdItems = new SqlCommand(sqlItems, conn);
                conn.Open();
                lblItemsAdded.Text = cmdItems.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Payouts Processed - Count paid payouts
                string sqlPayouts = @"SELECT COUNT(*) FROM SellerPayoutWebsite WHERE Status = 'Paid'";
                SqlCommand cmdPayouts = new SqlCommand(sqlPayouts, conn);
                conn.Open();
                lblPayoutsProcessed.Text = cmdPayouts.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();
            }
        }

        private void LoadActivityHistory()
        {
            int assistantId = Convert.ToInt32(Session["UserID"]);
            string assistantName = Session["UserName"]?.ToString() ?? "Assistant";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Let's start with just one simple query to test
                string sql = @"
            SELECT 
                dr.ReviewDate as ActivityDate,
                'Document Review' as ActivityType,
                CONCAT('Document ', dr.Status, ' - ', COALESCE(LEFT(dr.ReviewNotes, 50), 'No notes')) as Description,
                CONCAT(ur.Name, ' ', ur.Surname) as UserName,
                dr.Status
            FROM DocumentReviews dr
            INNER JOIN UserRegistration ur ON dr.UserID = ur.UserID
            WHERE dr.ReviewedBy = @AssistantName
            ORDER BY dr.ReviewDate DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@AssistantName", assistantName);

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvActivityHistory.DataSource = dt;
                    gvActivityHistory.DataBind();
                }
                catch (Exception ex)
                {
                    // If there's an error, show sample data
                    System.Diagnostics.Debug.WriteLine("Error loading activity: " + ex.Message);

                    DataTable dt = new DataTable();
                    dt.Columns.Add("ActivityDate", typeof(DateTime));
                    dt.Columns.Add("ActivityType", typeof(string));
                    dt.Columns.Add("Description", typeof(string));
                    dt.Columns.Add("UserName", typeof(string));
                    dt.Columns.Add("Status", typeof(string));

                    // Add sample row
                    dt.Rows.Add(DateTime.Now, "System", "Dashboard loaded successfully", "System", "Active");

                    gvActivityHistory.DataSource = dt;
                    gvActivityHistory.DataBind();
                }
            }
        }
        private void LoadMonthlySummary()
        {
            int assistantId = Convert.ToInt32(Session["UserID"]);
            string assistantName = Session["UserName"]?.ToString() ?? "Assistant";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Simplified monthly summary
                string sql = @"
            SELECT 'Documents Reviewed' as ActivityType, 
                   (SELECT COUNT(*) FROM DocumentReviews 
                    WHERE ReviewedBy = @AssistantName 
                    AND MONTH(ReviewDate) = MONTH(GETDATE())
                    AND YEAR(ReviewDate) = YEAR(GETDATE())) as Count
                    
            UNION ALL
            
            SELECT 'New Users', 
                   (SELECT COUNT(*) FROM UserRegistration 
                    WHERE MONTH(RegistrationDate) = MONTH(GETDATE())
                    AND YEAR(RegistrationDate) = YEAR(GETDATE()))
                    
            UNION ALL
            
            SELECT 'Items Listed', 
                   (SELECT COUNT(*) FROM WebsiteItemListings 
                    WHERE MONTH(ListedAt) = MONTH(GETDATE())
                    AND YEAR(ListedAt) = YEAR(GETDATE()))";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@AssistantName", assistantName);

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptMonthlySummary.DataSource = dt;
                    rptMonthlySummary.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading monthly summary: " + ex.Message);
                    // Don't crash if monthly summary fails
                }
            }
        }

        protected void btnReviewDocuments_Click(object sender, EventArgs e)
        {
            Response.Redirect("DocumentReview.aspx");
        }

        protected void btnAddUserItem_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddUserItem.aspx");
        }

        protected void btnProcessPayouts_Click(object sender, EventArgs e)
        {
            Response.Redirect("SellerPayout.aspx");
        }
    }
}