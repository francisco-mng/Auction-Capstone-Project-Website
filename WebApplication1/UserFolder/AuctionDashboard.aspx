<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AuctionDashboard.aspx.cs" Inherits="WebApplication1.UserFolder.AuctionDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 bg-dark text-white p-0 sidebar">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <h4 class="text-center text-light mb-4 border-bottom pb-2">User Panel</h4>

                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Home.aspx" class="nav-link text-white">
                                <i class="bi bi-speedometer2 me-2"></i> Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="AuctionDashboard.aspx" class="nav-link text-white active">
                                <i class="bi bi-graph-up me-2"></i> Auction Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="MyItems.aspx" class="nav-link text-white">
                                <i class="bi bi-box-seam me-2"></i> My Listings
                            </a>
                        </li>
                        <li>
                            <a href="MyBids.aspx" class="nav-link text-white">
                                <i class="bi bi-handbag me-2"></i> My Bids
                            </a>
                        </li>
                        <li>
                            <a href="Invoices.aspx" class="nav-link text-white">
                                <i class="bi bi-receipt me-2"></i> Invoices
                            </a>
                        </li>
                        <li>
                            <a href="Payouts.aspx" class="nav-link text-white">
                                <i class="bi bi-cash-coin me-2"></i> Payouts
                            </a>
                        </li>
                        <li>
                            <a href="Notifications.aspx" class="nav-link text-white">
                                <i class="bi bi-bell me-2"></i> Notifications
                            </a>
                        </li>
                        <li>
                            <a href="UserProfile.aspx" class="nav-link text-white">
                                <i class="bi bi-person me-2"></i> Profile
                            </a>
                        </li>
                        <li>
                            <a href="../Auction.aspx" class="nav-link text-white">
                                <i class="bi bi-gavel me-2"></i> Auctions
                            </a>
                        </li>
                    </ul>

                    <hr class="text-light" />
                    <a href="~/Logout.aspx" class="btn btn-outline-light w-100 mt-3">Logout</a>
                </div>
            </div>

            <!-- Main Content Area -->
            <div class="col-md-9 col-lg-10 p-4">
                <h2>Complete Auction Dashboard</h2>
                <p class="text-muted">Browse active auctions and place bids</p>

                <!-- Quick Stats -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card text-white bg-primary">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblActiveListings" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Active Listings</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-success">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblWinningBids" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Winning Bids</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-warning">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblPendingPayouts" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Pending Payouts</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-info">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblUnreadNotif" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Unread Notifications</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Active Auctions Section -->
                <div class="row">
                    <!-- Filter Section -->
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header">
                                <h5>Browse Active Auctions</h5>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label class="form-label">Filter by Condition</label>
                                    <asp:DropDownList ID="ddlConditionFilter" runat="server" CssClass="form-select" AutoPostBack="True">
                                        <asp:ListItem Text="All Conditions" Value=""></asp:ListItem>
                                        <asp:ListItem Text="New" Value="New"></asp:ListItem>
                                        <asp:ListItem Text="Used" Value="Used"></asp:ListItem>
                                        <asp:ListItem Text="Refurbished" Value="Refurbished"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <asp:Button ID="btnSearch" runat="server" Text="Apply Filters" CssClass="btn btn-primary w-100" OnClick="btnSearch_Click" />
                            </div>
                        </div>

                        <!-- Quick Actions -->
                        <div class="card mt-3">
                            <div class="card-header">
                                <h6>Quick Actions</h6>
                            </div>
                            <div class="card-body">
                                <asp:Button ID="btnSellItem" runat="server" Text="Sell New Item" 
                                    CssClass="btn btn-success w-100 mb-2" OnClick="btnSellItem_Click" />
                                <asp:Button ID="btnViewBids" runat="server" Text="View My Bids" 
                                    CssClass="btn btn-info w-100 mb-2" OnClick="btnViewBids_Click" />
                                <asp:Button ID="btnViewInvoices" runat="server" Text="View Invoices" 
                                    CssClass="btn btn-warning w-100" OnClick="btnViewInvoices_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Active Auctions Grid -->
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header">
                                <h5>Active Auction Items</h5>
                            </div>
                            <div class="card-body">
                                <asp:GridView ID="gvActiveAuctions" runat="server" AutoGenerateColumns="False" 
                                    DataKeyNames="ItemId" DataSourceID="SqlDataSource2" 
                                    CssClass="table table-striped table-bordered" OnRowCommand="gvActiveAuctions_RowCommand"
                                    EmptyDataText="No active auctions found.">
                                    <Columns>
                                        <asp:CommandField ShowSelectButton="True" ButtonType="Button" SelectText="Place Bid" />
                                        <asp:BoundField DataField="ItemId" HeaderText="Item ID" ReadOnly="True" />
                                        <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                                        <asp:BoundField DataField="Condition" HeaderText="Condition" />
                                        <asp:BoundField DataField="CurrentBid" HeaderText="Current Bid" DataFormatString="{0:C}" />
                                        <asp:BoundField DataField="YourMaxBid" HeaderText="Your Max Bid" DataFormatString="{0:C}" />
                                        <asp:BoundField DataField="TimeLeft" HeaderText="Time Left" />
                                        <asp:BoundField DataField="BidStatus" HeaderText="Status" />
                                    </Columns>
                                </asp:GridView>
                                
                                <asp:SqlDataSource runat="server" ID="SqlDataSource2" 
                                    ConnectionString='<%$ ConnectionStrings:AuctionDB %>' 
                                    SelectCommand="SELECT 
                                        i.ItemId,
                                        i.ItemName,
                                        i.Condition,
                                        ISNULL((SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = i.ItemId), i.StartingPrice) as CurrentBid,
                                        ISNULL((SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = i.ItemId AND BidderId = @UserID), 0) as YourMaxBid,
                                        CASE 
                                            WHEN i.EndDate IS NOT NULL THEN 
                                                CASE 
                                                    WHEN i.EndDate > GETDATE() THEN 
                                                        CONCAT(DATEDIFF(HOUR, GETDATE(), i.EndDate), ' hours')
                                                    ELSE 'Ended'
                                                END
                                            WHEN i.ApprovedAt IS NOT NULL THEN
                                                CASE 
                                                    WHEN DATEADD(DAY, 7, i.ApprovedAt) > GETDATE() THEN 
                                                        CONCAT(DATEDIFF(HOUR, GETDATE(), DATEADD(DAY, 7, i.ApprovedAt)), ' hours')
                                                    ELSE 'Ended'
                                                END
                                            ELSE 'Not started'
                                        END as TimeLeft,
                                        CASE 
                                            WHEN i.UserID = @UserID THEN 'Your Item'
                                            WHEN EXISTS (SELECT 1 FROM WebsiteBids WHERE ItemId = i.ItemId AND BidderId = @UserID AND Amount = (SELECT MAX(Amount) FROM WebsiteBids WHERE ItemId = i.ItemId)) THEN 'Winning'
                                            WHEN EXISTS (SELECT 1 FROM WebsiteBids WHERE ItemId = i.ItemId AND BidderId = @UserID) THEN 'Outbid'
                                            ELSE 'Not Bid'
                                        END as BidStatus
                                    FROM WebsiteItemListings i
                                    WHERE i.Status = 'Active'
                                    AND i.UserID != @UserID
                                    AND (@Condition IS NULL OR i.Condition = @Condition)
                                    AND (i.EndDate IS NULL OR i.EndDate > GETDATE() 
                                         OR (i.EndDate IS NULL AND i.ApprovedAt IS NOT NULL AND DATEADD(DAY, 7, i.ApprovedAt) > GETDATE()))
                                    ORDER BY TimeLeft ASC">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="UserID" SessionField="UserID" Type="Int32" />
                                        <asp:ControlParameter ControlID="ddlConditionFilter" PropertyName="SelectedValue" Name="Condition" Type="String" ConvertEmptyStringToNull="true" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Bid Placement Section -->
                <div class="row mt-4" id="bidSection" runat="server" visible="false">
                    <div class="col-12">
                        <div class="card bg-light">
                            <div class="card-header bg-secondary text-white">
                                <h5><b>Place Your Bid</b></h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6">
                                        <asp:Label ID="lblSelectedItem" runat="server" Text="Selected Item: " Font-Bold="True"></asp:Label>
                                        <br />
                                        <h5>
                                            Your Maximum Bid: &nbsp; 
                                            <asp:TextBox ID="txtBidAmount" runat="server" CssClass="form-control d-inline-block" Width="200px" TextMode="Number" step="0.01"></asp:TextBox>
                                            <asp:Button ID="btnPlaceBid" runat="server" Text="Place Bid" CssClass="btn btn-success ms-2" 
                                                Height="40px" OnClick="btnPlaceBid_Click" />
                                        </h5>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="alert alert-info">
                                            <strong>Bid Rules:</strong><br />
                                            • Bid must be higher than current bid<br />
                                            • You can't bid on your own items<br />
                                            • Bids are binding - please bid responsibly
                                        </div>
                                    </div>
                                </div>
                                <div class="mt-2">
                                    <asp:Label ID="lblBidStatus" runat="server" Text="Ready to place bid..." Font-Size="Medium" Font-Italic="True" ForeColor="#669900"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Recent Activity -->
                <div class="row mt-4">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h5>Recent Activity</h5>
                            </div>
                            <div class="card-body">
                                <asp:GridView ID="gvRecentActivity" runat="server" AutoGenerateColumns="False" 
                                    CssClass="table table-sm" EmptyDataText="No recent activity">
                                    <Columns>
                                        <asp:BoundField DataField="ActivityType" HeaderText="Activity" />
                                        <asp:BoundField DataField="ItemName" HeaderText="Item" />
                                        <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                                        <asp:BoundField DataField="ActivityDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                                        <asp:BoundField DataField="Status" HeaderText="Status" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Data Sources for Bid Processing -->
    <asp:SqlDataSource ID="DSInsertBid" runat="server"
        ConnectionString='<%$ ConnectionStrings:AuctionDB %>'
        InsertCommand="INSERT INTO WebsiteBids (ItemId, BidderId, Amount, PlacedAt) VALUES (@ItemId, @BidderId, @Amount, GETDATE())">
        <InsertParameters>
            <asp:Parameter Name="ItemId" Type="Int32" />
            <asp:Parameter Name="BidderId" Type="Int32" />
            <asp:Parameter Name="Amount" Type="Decimal" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>