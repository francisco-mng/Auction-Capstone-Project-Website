using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.ManagerFolder
{
    public partial class Reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Session["IsAuthenticated"] is bool isAuth) || !isAuth)
            {
                Response.Redirect("/Login.aspx");
                return;
            }

            if ((Session["UserRole"]?.ToString() ?? "") != "Manager")
            {
                Response.Redirect("/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Set default date range (last 30 days)
                txtFromDate.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                txtToDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

                // Load initial summary report
                LoadSummaryReport();
            }
        }

        protected void ddlReportType_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Show only the selected report panel
            ShowSelectedReport();
        }

        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            string reportType = ddlReportType.SelectedValue;

            switch (reportType)
            {
                case "Summary":
                    LoadSummaryReport();
                    break;
                case "Users":
                    LoadUsersReport();
                    break;
                case "Items":
                    LoadItemsReport();
                    break;
                case "Financial":
                    LoadFinancialReport();
                    break;
                case "Payouts":
                    LoadPayoutsReport();
                    break;
                case "SellerRevenue":
                    LoadSellerRevenueReport();
                    break;
            }

            ShowSelectedReport();
        }

        private void ShowSelectedReport()
        {
            // Hide all panels first
            pnlSummary.Visible = false;
            pnlUsers.Visible = false;
            pnlItems.Visible = false;
            pnlFinancial.Visible = false;
            pnlPayouts.Visible = false;
            pnlSellerRevenue.Visible = false;

            // Show selected panel
            string reportType = ddlReportType.SelectedValue;
            switch (reportType)
            {
                case "Summary":
                    pnlSummary.Visible = true;
                    break;
                case "Users":
                    pnlUsers.Visible = true;
                    break;
                case "Items":
                    pnlItems.Visible = true;
                    break;
                case "Financial":
                    pnlFinancial.Visible = true;
                    break;
                case "Payouts":
                    pnlPayouts.Visible = true;
                    break;
                case "SellerRevenue":
                    pnlSellerRevenue.Visible = true;
                    break;
            }
        }

        private DateTime GetFromDate()
        {
            return DateTime.TryParse(txtFromDate.Text, out DateTime fromDate) ? fromDate : DateTime.Now.AddDays(-30);
        }

        private DateTime GetToDate()
        {
            return DateTime.TryParse(txtToDate.Text, out DateTime toDate) ? toDate.AddDays(1).AddSeconds(-1) : DateTime.Now;
        }

        private void LoadSummaryReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Total Users
                string sqlUsers = "SELECT COUNT(*) FROM UserRegistration WHERE RegistrationDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdUsers = new SqlCommand(sqlUsers, conn);
                cmdUsers.Parameters.AddWithValue("@FromDate", fromDate);
                cmdUsers.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalUsersReport.Text = cmdUsers.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Total Items
                string sqlItems = "SELECT COUNT(*) FROM WebsiteItemListings WHERE ListedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdItems = new SqlCommand(sqlItems, conn);
                cmdItems.Parameters.AddWithValue("@FromDate", fromDate);
                cmdItems.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalItemsReport.Text = cmdItems.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Total Revenue
                string sqlRevenue = "SELECT ISNULL(SUM(SaleAmount), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdRevenue = new SqlCommand(sqlRevenue, conn);
                cmdRevenue.Parameters.AddWithValue("@FromDate", fromDate);
                cmdRevenue.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalRevenueReport.Text = Convert.ToDecimal(cmdRevenue.ExecuteScalar()).ToString("N0");
                conn.Close();

                // Total Commission
                string sqlCommission = "SELECT ISNULL(SUM(Commission), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdCommission = new SqlCommand(sqlCommission, conn);
                cmdCommission.Parameters.AddWithValue("@FromDate", fromDate);
                cmdCommission.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalCommissionReport.Text = Convert.ToDecimal(cmdCommission.ExecuteScalar()).ToString("N0");
                conn.Close();
            }
        }

        private void LoadUsersReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // New Users Count
                string sqlNewUsers = "SELECT COUNT(*) FROM UserRegistration WHERE RegistrationDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdNewUsers = new SqlCommand(sqlNewUsers, conn);
                cmdNewUsers.Parameters.AddWithValue("@FromDate", fromDate);
                cmdNewUsers.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblNewUsers.Text = cmdNewUsers.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Verified Users (users with documents reviewed and approved)
                string sqlVerified = @"
                    SELECT COUNT(DISTINCT ur.UserID) 
                    FROM UserRegistration ur
                    LEFT JOIN DocumentReviews dr ON ur.UserID = dr.UserID
                    WHERE ur.RegistrationDate BETWEEN @FromDate AND @ToDate
                    AND (dr.Status = 'Approved' OR dr.Status IS NULL)";
                SqlCommand cmdVerified = new SqlCommand(sqlVerified, conn);
                cmdVerified.Parameters.AddWithValue("@FromDate", fromDate);
                cmdVerified.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblVerifiedUsers.Text = cmdVerified.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Active Users (users who have placed bids)
                string sqlActive = @"
                    SELECT COUNT(DISTINCT b.BidderId) 
                    FROM WebsiteBids b
                    INNER JOIN UserRegistration ur ON b.BidderId = ur.UserID
                    WHERE b.PlacedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdActive = new SqlCommand(sqlActive, conn);
                cmdActive.Parameters.AddWithValue("@FromDate", fromDate);
                cmdActive.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblActiveUsers.Text = cmdActive.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // User Details
                string sqlUsers = @"
                    SELECT Name, Email, IDNumber, PhoneNumber, RegistrationDate 
                    FROM UserRegistration 
                    WHERE RegistrationDate BETWEEN @FromDate AND @ToDate
                    ORDER BY RegistrationDate DESC";

                SqlCommand cmdUsers = new SqlCommand(sqlUsers, conn);
                cmdUsers.Parameters.AddWithValue("@FromDate", fromDate);
                cmdUsers.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmdUsers);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUserReport.DataSource = dt;
                gvUserReport.DataBind();
                conn.Close();
            }
        }

        private void LoadItemsReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Items by Status
                string sqlActive = "SELECT COUNT(*) FROM WebsiteItemListings WHERE Status = 'Active' AND ListedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdActive = new SqlCommand(sqlActive, conn);
                cmdActive.Parameters.AddWithValue("@FromDate", fromDate);
                cmdActive.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblActiveItems.Text = cmdActive.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlSold = "SELECT COUNT(*) FROM WebsiteItemListings WHERE Status = 'Sold' AND ListedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdSold = new SqlCommand(sqlSold, conn);
                cmdSold.Parameters.AddWithValue("@FromDate", fromDate);
                cmdSold.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblSoldItems.Text = cmdSold.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlPending = "SELECT COUNT(*) FROM WebsiteItemListings WHERE Status = 'Pending' AND ListedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdPending = new SqlCommand(sqlPending, conn);
                cmdPending.Parameters.AddWithValue("@FromDate", fromDate);
                cmdPending.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblPendingItems.Text = cmdPending.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlTotal = "SELECT COUNT(*) FROM WebsiteItemListings WHERE ListedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdTotal = new SqlCommand(sqlTotal, conn);
                cmdTotal.Parameters.AddWithValue("@FromDate", fromDate);
                cmdTotal.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalItemsPeriod.Text = cmdTotal.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Items Details
                string sqlItems = @"
                    SELECT wil.ItemName, wil.Condition, wil.Status, wil.StartingPrice, wil.ListedAt, ur.Name as UserName
                    FROM WebsiteItemListings wil
                    INNER JOIN UserRegistration ur ON wil.UserID = ur.UserID
                    WHERE wil.ListedAt BETWEEN @FromDate AND @ToDate
                    ORDER BY wil.ListedAt DESC";

                SqlCommand cmdItems = new SqlCommand(sqlItems, conn);
                cmdItems.Parameters.AddWithValue("@FromDate", fromDate);
                cmdItems.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmdItems);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvItemsReport.DataSource = dt;
                gvItemsReport.DataBind();
                conn.Close();
            }
        }

        private void LoadFinancialReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Financial Totals
                string sqlSales = "SELECT ISNULL(SUM(SaleAmount), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdSales = new SqlCommand(sqlSales, conn);
                cmdSales.Parameters.AddWithValue("@FromDate", fromDate);
                cmdSales.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalSales.Text = Convert.ToDecimal(cmdSales.ExecuteScalar()).ToString("N0");
                conn.Close();

                string sqlCommission = "SELECT ISNULL(SUM(Commission), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdCommission = new SqlCommand(sqlCommission, conn);
                cmdCommission.Parameters.AddWithValue("@FromDate", fromDate);
                cmdCommission.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalCommission.Text = Convert.ToDecimal(cmdCommission.ExecuteScalar()).ToString("N0");
                conn.Close();

                string sqlInvoices = "SELECT COUNT(*) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdInvoices = new SqlCommand(sqlInvoices, conn);
                cmdInvoices.Parameters.AddWithValue("@FromDate", fromDate);
                cmdInvoices.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalInvoices.Text = cmdInvoices.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                // Financial Details
                string sqlFinancial = @"
                    SELECT InvoiceNumber, ItemName, SaleAmount, Commission, NetAmount, InvoiceDate, PaymentStatus
                    FROM InvoiceWebsite 
                    WHERE InvoiceDate BETWEEN @FromDate AND @ToDate
                    ORDER BY InvoiceDate DESC";

                SqlCommand cmdFinancial = new SqlCommand(sqlFinancial, conn);
                cmdFinancial.Parameters.AddWithValue("@FromDate", fromDate);
                cmdFinancial.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmdFinancial);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvFinancialReport.DataSource = dt;
                gvFinancialReport.DataBind();
                conn.Close();
            }
        }

        private void LoadPayoutsReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Payouts by Status
                string sqlPending = "SELECT COUNT(*) FROM SellerPayoutWebsite WHERE Status = 'Pending' AND CreatedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdPending = new SqlCommand(sqlPending, conn);
                cmdPending.Parameters.AddWithValue("@FromDate", fromDate);
                cmdPending.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblPendingPayouts.Text = cmdPending.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlApproved = "SELECT COUNT(*) FROM SellerPayoutWebsite WHERE Status = 'Approved' AND CreatedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdApproved = new SqlCommand(sqlApproved, conn);
                cmdApproved.Parameters.AddWithValue("@FromDate", fromDate);
                cmdApproved.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblApprovedPayouts.Text = cmdApproved.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlPaid = "SELECT COUNT(*) FROM SellerPayoutWebsite WHERE Status = 'Paid' AND CreatedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdPaid = new SqlCommand(sqlPaid, conn);
                cmdPaid.Parameters.AddWithValue("@FromDate", fromDate);
                cmdPaid.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblPaidPayouts.Text = cmdPaid.ExecuteScalar()?.ToString() ?? "0";
                conn.Close();

                string sqlTotalAmount = "SELECT ISNULL(SUM(Amount), 0) FROM SellerPayoutWebsite WHERE CreatedAt BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdTotalAmount = new SqlCommand(sqlTotalAmount, conn);
                cmdTotalAmount.Parameters.AddWithValue("@FromDate", fromDate);
                cmdTotalAmount.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                lblTotalPayoutAmount.Text = Convert.ToDecimal(cmdTotalAmount.ExecuteScalar()).ToString("N0");
                conn.Close();

                // Payouts Details
                string sqlPayouts = @"
                    SELECT 
                        (u.Name + ' ' + u.Surname) as SellerName,
                        wil.ItemName,
                        sp.Amount,
                        sp.Status,
                        sp.CreatedAt,
                        sp.ApprovedAt,
                        sp.PaidAt
                    FROM SellerPayoutWebsite sp
                    INNER JOIN UserRegistration u ON sp.SellerID = u.UserID
                    INNER JOIN WebsiteItemListings wil ON sp.ItemID = wil.ItemID
                    WHERE sp.CreatedAt BETWEEN @FromDate AND @ToDate
                    ORDER BY sp.CreatedAt DESC";

                SqlCommand cmdPayouts = new SqlCommand(sqlPayouts, conn);
                cmdPayouts.Parameters.AddWithValue("@FromDate", fromDate);
                cmdPayouts.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmdPayouts);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvPayoutsReport.DataSource = dt;
                gvPayoutsReport.DataBind();
                conn.Close();
            }
        }

        private void LoadSellerRevenueReport()
        {
            DateTime fromDate = GetFromDate();
            DateTime toDate = GetToDate();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Total Gross Revenue (Sum of all sale amounts)
                string sqlGrossRevenue = "SELECT ISNULL(SUM(SaleAmount), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdGrossRevenue = new SqlCommand(sqlGrossRevenue, conn);
                cmdGrossRevenue.Parameters.AddWithValue("@FromDate", fromDate);
                cmdGrossRevenue.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                decimal totalGrossRevenue = Convert.ToDecimal(cmdGrossRevenue.ExecuteScalar());
                lblTotalGrossRevenue.Text = totalGrossRevenue.ToString("N0");
                conn.Close();

                // Total Commission Earned
                string sqlCommission = "SELECT ISNULL(SUM(Commission), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdCommission = new SqlCommand(sqlCommission, conn);
                cmdCommission.Parameters.AddWithValue("@FromDate", fromDate);
                cmdCommission.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                decimal totalCommission = Convert.ToDecimal(cmdCommission.ExecuteScalar());
                lblTotalCommissionEarned.Text = totalCommission.ToString("N0");
                conn.Close();

                // Total Payout to Sellers (Net Amount)
                string sqlPayout = "SELECT ISNULL(SUM(NetAmount), 0) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdPayout = new SqlCommand(sqlPayout, conn);
                cmdPayout.Parameters.AddWithValue("@FromDate", fromDate);
                cmdPayout.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                decimal totalPayout = Convert.ToDecimal(cmdPayout.ExecuteScalar());
                lblTotalPayoutToSellers.Text = totalPayout.ToString("N0");
                conn.Close();

                // Calculate percentages
                decimal commissionPercentage = totalGrossRevenue > 0 ? (totalCommission / totalGrossRevenue) * 100 : 0;
                decimal sellerPercentage = totalGrossRevenue > 0 ? (totalPayout / totalGrossRevenue) * 100 : 0;

                lblCommissionRate.Text = commissionPercentage.ToString("F1") + "%";
                lblCommissionPercentage.Text = commissionPercentage.ToString("F1") + "%";
                lblSellerPercentage.Text = sellerPercentage.ToString("F1") + "%";

                // Performance Metrics
                string sqlTransactions = "SELECT COUNT(*) FROM InvoiceWebsite WHERE InvoiceDate BETWEEN @FromDate AND @ToDate";
                SqlCommand cmdTransactions = new SqlCommand(sqlTransactions, conn);
                cmdTransactions.Parameters.AddWithValue("@FromDate", fromDate);
                cmdTransactions.Parameters.AddWithValue("@ToDate", toDate);
                conn.Open();
                int transactionCount = Convert.ToInt32(cmdTransactions.ExecuteScalar());
                lblCompletedTransactions.Text = transactionCount.ToString();

                decimal avgTransactionValue = transactionCount > 0 ? totalGrossRevenue / transactionCount : 0;
                lblAvgTransactionValue.Text = avgTransactionValue.ToString("N0");
                conn.Close();

                // Detailed Revenue Breakdown
                string sqlRevenueDetails = @"
                    SELECT 
                        iw.InvoiceNumber,
                        iw.ItemName,
                        (u.Name + ' ' + u.Surname) as SellerName,
                        iw.SaleAmount,
                        iw.Commission,
                        iw.NetAmount,
                        CASE 
                            WHEN iw.SaleAmount > 0 THEN (iw.Commission / iw.SaleAmount)
                            ELSE 0 
                        END as CommissionRate,
                        iw.InvoiceDate
                    FROM InvoiceWebsite iw
                    INNER JOIN WebsiteItemListings wil ON iw.ItemName = wil.ItemName
                    INNER JOIN UserRegistration u ON wil.UserID = u.UserID
                    WHERE iw.InvoiceDate BETWEEN @FromDate AND @ToDate
                    ORDER BY iw.InvoiceDate DESC";

                SqlCommand cmdRevenueDetails = new SqlCommand(sqlRevenueDetails, conn);
                cmdRevenueDetails.Parameters.AddWithValue("@FromDate", fromDate);
                cmdRevenueDetails.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter daDetails = new SqlDataAdapter(cmdRevenueDetails);
                DataTable dtDetails = new DataTable();
                daDetails.Fill(dtDetails);
                gvSellerRevenueDetails.DataSource = dtDetails;
                gvSellerRevenueDetails.DataBind();
                conn.Close();

                // Top Performing Sellers
                string sqlTopSellers = @"
                    SELECT 
                        (u.Name + ' ' + u.Surname) as SellerName,
                        SUM(iw.SaleAmount) as TotalSales,
                        SUM(iw.Commission) as TotalCommission,
                        SUM(iw.NetAmount) as TotalPayout,
                        COUNT(iw.InvoiceID) as TransactionCount,
                        CASE 
                            WHEN SUM(iw.SaleAmount) > 0 THEN SUM(iw.Commission) / SUM(iw.SaleAmount)
                            ELSE 0 
                        END as AvgCommissionRate
                    FROM InvoiceWebsite iw
                    INNER JOIN WebsiteItemListings wil ON iw.ItemName = wil.ItemName
                    INNER JOIN UserRegistration u ON wil.UserID = u.UserID
                    WHERE iw.InvoiceDate BETWEEN @FromDate AND @ToDate
                    GROUP BY u.Name, u.Surname
                    ORDER BY TotalSales DESC";

                SqlCommand cmdTopSellers = new SqlCommand(sqlTopSellers, conn);
                cmdTopSellers.Parameters.AddWithValue("@FromDate", fromDate);
                cmdTopSellers.Parameters.AddWithValue("@ToDate", toDate);

                conn.Open();
                SqlDataAdapter daTopSellers = new SqlDataAdapter(cmdTopSellers);
                DataTable dtTopSellers = new DataTable();
                daTopSellers.Fill(dtTopSellers);
                gvTopSellers.DataSource = dtTopSellers;
                gvTopSellers.DataBind();
                conn.Close();
            }
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            // Placeholder for PDF export functionality
            // You can implement this using libraries like iTextSharp
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('PDF export functionality would be implemented here.');", true);
        }

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            // Placeholder for Excel export functionality
            // You can implement this using EPPlus or similar libraries
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Excel export functionality would be implemented here.');", true);
        }
    }
}