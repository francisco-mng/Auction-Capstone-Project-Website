<%@ Page Title="Manager Reports" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="WebApplication1.ManagerFolder.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 bg-dark text-white p-0 sidebar">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <h4 class="text-center text-light mb-4 border-bottom pb-2">Manager Panel</h4>

                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Home.aspx" class="nav-link text-white">
                                <i class="fas fa-tachometer-alt me-2"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="PaymentApproval.aspx" class="nav-link text-white">
                                <i class="fas fa-check-circle me-2"></i> Payment Approvals
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="Reports.aspx" class="nav-link text-white active">
                                <i class="fas fa-chart-line me-2"></i> Reports
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="RegisterAssistant.aspx" class="nav-link text-white">
                                <i class="fas fa-user-plus me-2"></i> Register Assistant
                            </a>
                        </li>
                    </ul>

                    <hr class="text-light" />
                    <a href="~/Logout.aspx" class="btn btn-outline-light w-100 mt-3">Logout</a>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 p-4">
                <h2>Business Reports & Analytics</h2>
                <p class="text-muted">Comprehensive business intelligence and reporting</p>
                <hr />

                <!-- Report Filters -->
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">Report Filters</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-3">
                                <label class="form-label">Report Type</label>
                                <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged">
                                    <asp:ListItem Text="Summary Overview" Value="Summary"></asp:ListItem>
                                    <asp:ListItem Text="User Registration" Value="Users"></asp:ListItem>
                                    <asp:ListItem Text="Item Listings" Value="Items"></asp:ListItem>
                                    <asp:ListItem Text="Financial Report" Value="Financial"></asp:ListItem>
                                    <asp:ListItem Text="Payouts Report" Value="Payouts"></asp:ListItem>
                                    <asp:ListItem Text="Seller Payout Revenue" Value="SellerRevenue"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">From Date</label>
                                <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">To Date</label>
                                <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">&nbsp;</label>
                                <div class="d-grid gap-2">
                                    <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" 
                                        CssClass="btn btn-primary" OnClick="btnGenerateReport_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Summary Report -->
                <asp:Panel ID="pnlSummary" runat="server" Visible="true">
                    <div class="row mb-4">
                        <div class="col-12">
                            <div class="card">
                                <div class="card-header">
                                    <h5 class="mb-0">Business Summary Overview</h5>
                                </div>
                                <div class="card-body">
                                    <div class="row text-center">
                                        <div class="col-md-3 mb-3">
                                            <div class="card bg-primary text-white">
                                                <div class="card-body">
                                                    <h3><asp:Label ID="lblTotalUsersReport" runat="server" Text="0"></asp:Label></h3>
                                                    <p>Total Users</p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 mb-3">
                                            <div class="card bg-success text-white">
                                                <div class="card-body">
                                                    <h3><asp:Label ID="lblTotalItemsReport" runat="server" Text="0"></asp:Label></h3>
                                                    <p>Total Items</p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 mb-3">
                                            <div class="card bg-warning text-white">
                                                <div class="card-body">
                                                    <h3>R<asp:Label ID="lblTotalRevenueReport" runat="server" Text="0"></asp:Label></h3>
                                                    <p>Total Revenue</p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 mb-3">
                                            <div class="card bg-info text-white">
                                                <div class="card-body">
                                                    <h3>R<asp:Label ID="lblTotalCommissionReport" runat="server" Text="0"></asp:Label></h3>
                                                    <p>Total Commission</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <!-- User Registration Report -->
                <asp:Panel ID="pnlUsers" runat="server" Visible="false">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">User Registration Report</h5>
                        </div>
                        <div class="card-body">
                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-primary"><asp:Label ID="lblNewUsers" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">New Users in Period</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-success"><asp:Label ID="lblVerifiedUsers" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Verified Users</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-info"><asp:Label ID="lblActiveUsers" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Active Users</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <asp:GridView ID="gvUserReport" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped" EmptyDataText="No user data found for the selected period">
                                <Columns>
                                    <asp:BoundField DataField="Name" HeaderText="Name" />
                                    <asp:BoundField DataField="Email" HeaderText="Email" />
                                    <asp:BoundField DataField="IDNumber" HeaderText="ID Number" />
                                    <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" />
                                    <asp:BoundField DataField="RegistrationDate" HeaderText="Registered" DataFormatString="{0:yyyy-MM-dd}" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Items Report -->
                <asp:Panel ID="pnlItems" runat="server" Visible="false">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Items Listing Report</h5>
                        </div>
                        <div class="card-body">
                            <div class="row mb-3">
                                <div class="col-md-3">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-primary"><asp:Label ID="lblActiveItems" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Active Items</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-success"><asp:Label ID="lblSoldItems" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Sold Items</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-warning"><asp:Label ID="lblPendingItems" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Pending Items</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-light">
                                        <div class="card-body text-center">
                                            <h4 class="text-info"><asp:Label ID="lblTotalItemsPeriod" runat="server" Text="0"></asp:Label></h4>
                                            <p class="text-muted">Total in Period</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <asp:GridView ID="gvItemsReport" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped" EmptyDataText="No item data found for the selected period">
                                <Columns>
                                    <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                                    <asp:BoundField DataField="Condition" HeaderText="Condition" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" />
                                    <asp:BoundField DataField="StartingPrice" HeaderText="Price" DataFormatString="{0:C}" />
                                    <asp:BoundField DataField="ListedAt" HeaderText="Listed Date" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:BoundField DataField="UserName" HeaderText="Listed By" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Financial Report -->
                <asp:Panel ID="pnlFinancial" runat="server" Visible="false">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Financial Report</h5>
                        </div>
                        <div class="card-body">
                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <div class="card bg-success text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalSales" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Sales</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-warning text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalCommission" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Commission</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-info text-white">
                                        <div class="card-body text-center">
                                            <h3><asp:Label ID="lblTotalInvoices" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Invoices</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <asp:GridView ID="gvFinancialReport" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped" EmptyDataText="No financial data found for the selected period">
                                <Columns>
                                    <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
                                    <asp:BoundField DataField="ItemName" HeaderText="Item" />
                                    <asp:BoundField DataField="SaleAmount" HeaderText="Sale Amount" DataFormatString="{0:C}" />
                                    <asp:BoundField DataField="Commission" HeaderText="Commission" DataFormatString="{0:C}" />
                                    <asp:BoundField DataField="NetAmount" HeaderText="Net Amount" DataFormatString="{0:C}" />
                                    <asp:BoundField DataField="InvoiceDate" HeaderText="Invoice Date" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:BoundField DataField="PaymentStatus" HeaderText="Status" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Payouts Report -->
                <asp:Panel ID="pnlPayouts" runat="server" Visible="false">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Payouts Report</h5>
                        </div>
                        <div class="card-body">
                            <div class="row mb-3">
                                <div class="col-md-3">
                                    <div class="card bg-warning text-white">
                                        <div class="card-body text-center">
                                            <h3><asp:Label ID="lblPendingPayouts" runat="server" Text="0"></asp:Label></h3>
                                            <p>Pending Payouts</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-success text-white">
                                        <div class="card-body text-center">
                                            <h3><asp:Label ID="lblApprovedPayouts" runat="server" Text="0"></asp:Label></h3>
                                            <p>Approved Payouts</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-info text-white">
                                        <div class="card-body text-center">
                                            <h3><asp:Label ID="lblPaidPayouts" runat="server" Text="0"></asp:Label></h3>
                                            <p>Paid Payouts</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-primary text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalPayoutAmount" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Payout Amount</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <asp:GridView ID="gvPayoutsReport" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped" EmptyDataText="No payout data found for the selected period">
                                <Columns>
                                    <asp:BoundField DataField="SellerName" HeaderText="Seller" />
                                    <asp:BoundField DataField="ItemName" HeaderText="Item" />
                                    <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" />
                                    <asp:BoundField DataField="CreatedAt" HeaderText="Requested" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:BoundField DataField="ApprovedAt" HeaderText="Approved" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:BoundField DataField="PaidAt" HeaderText="Paid" DataFormatString="{0:yyyy-MM-dd}" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Seller Payout Revenue Report -->
                <asp:Panel ID="pnlSellerRevenue" runat="server" Visible="false">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Seller Payout Revenue Analysis</h5>
                        </div>
                        <div class="card-body">
                            <div class="row mb-4">
                                <div class="col-md-3">
                                    <div class="card bg-success text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalGrossRevenue" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Gross Revenue</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-warning text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalCommissionEarned" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Commission Earned</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-info text-white">
                                        <div class="card-body text-center">
                                            <h3>R<asp:Label ID="lblTotalPayoutToSellers" runat="server" Text="0"></asp:Label></h3>
                                            <p>Total Payout to Sellers</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="card bg-primary text-white">
                                        <div class="card-body text-center">
                                            <h3><asp:Label ID="lblCommissionRate" runat="server" Text="0%"></asp:Label></h3>
                                            <p>Average Commission Rate</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Revenue Breakdown -->
                            <div class="row mb-4">
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h6 class="mb-0">Revenue Distribution</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="row text-center">
                                                <div class="col-6">
                                                    <h4 class="text-success"><asp:Label ID="lblCommissionPercentage" runat="server" Text="0%"></asp:Label></h4>
                                                    <small class="text-muted">Commission (Our Share)</small>
                                                </div>
                                                <div class="col-6">
                                                    <h4 class="text-info"><asp:Label ID="lblSellerPercentage" runat="server" Text="0%"></asp:Label></h4>
                                                    <small class="text-muted">Seller Payout (Their Share)</small>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h6 class="mb-0">Performance Metrics</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="row text-center">
                                                <div class="col-6">
                                                    <h4><asp:Label ID="lblCompletedTransactions" runat="server" Text="0"></asp:Label></h4>
                                                    <small class="text-muted">Completed Transactions</small>
                                                </div>
                                                <div class="col-6">
                                                    <h4>R<asp:Label ID="lblAvgTransactionValue" runat="server" Text="0"></asp:Label></h4>
                                                    <small class="text-muted">Avg Transaction Value</small>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Detailed Revenue Breakdown -->
                            <div class="card">
                                <div class="card-header">
                                    <h6 class="mb-0">Detailed Revenue Breakdown by Item</h6>
                                </div>
                                <div class="card-body">
                                    <asp:GridView ID="gvSellerRevenueDetails" runat="server" AutoGenerateColumns="False" 
                                        CssClass="table table-striped" EmptyDataText="No revenue data found for the selected period">
                                        <Columns>
                                            <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
                                            <asp:BoundField DataField="ItemName" HeaderText="Item" />
                                            <asp:BoundField DataField="SellerName" HeaderText="Seller" />
                                            <asp:BoundField DataField="SaleAmount" HeaderText="Gross Revenue" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="Commission" HeaderText="Our Commission" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="NetAmount" HeaderText="Seller Payout" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="CommissionRate" HeaderText="Commission Rate" DataFormatString="{0:P}" />
                                            <asp:BoundField DataField="InvoiceDate" HeaderText="Sale Date" DataFormatString="{0:yyyy-MM-dd}" />
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>

                            <!-- Top Performing Sellers -->
                            <div class="card mt-4">
                                <div class="card-header">
                                    <h6 class="mb-0">Top Performing Sellers</h6>
                                </div>
                                <div class="card-body">
                                    <asp:GridView ID="gvTopSellers" runat="server" AutoGenerateColumns="False" 
                                        CssClass="table table-striped" EmptyDataText="No seller data found">
                                        <Columns>
                                            <asp:BoundField DataField="SellerName" HeaderText="Seller" />
                                            <asp:BoundField DataField="TotalSales" HeaderText="Total Sales" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="TotalCommission" HeaderText="Commission Generated" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="TotalPayout" HeaderText="Total Payout" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="TransactionCount" HeaderText="Transactions" />
                                            <asp:BoundField DataField="AvgCommissionRate" HeaderText="Avg Commission Rate" DataFormatString="{0:P}" />
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Export Options -->
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Export Report</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4">
                                <asp:Button ID="btnExportPDF" runat="server" Text="Export to PDF" 
                                    CssClass="btn btn-danger w-100" OnClick="btnExportPDF_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button ID="btnExportExcel" runat="server" Text="Export to Excel" 
                                    CssClass="btn btn-success w-100" OnClick="btnExportExcel_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button ID="btnPrint" runat="server" Text="Print Report" 
                                    CssClass="btn btn-primary w-100" OnClientClick="window.print(); return false;" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>