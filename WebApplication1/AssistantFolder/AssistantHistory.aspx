<%@ Page Title="Assistant Activity History" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="AssistantHistory.aspx.cs" 
    Inherits="WebApplication1.AssistantFolder.AssistantHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 bg-dark text-white p-0 sidebar">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <h4 class="text-center text-light mb-4 border-bottom pb-2">Assistant Panel</h4>
                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Home.aspx" class="nav-link text-white">
                                <i class="bi bi-speedometer2 me-2"></i> Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="AssistantHistory.aspx" class="nav-link text-white active">
                                <i class="bi bi-clock-history me-2"></i> My Activity
                            </a>
                        </li>
                        <li>
                            <a href="DocumentReview.aspx" class="nav-link text-white">
                                <i class="bi bi-file-earmark-check me-2"></i> Review Documents
                            </a>
                        </li>
                        <li>
                            <a href="RegisterUser.aspx" class="nav-link text-white">
                                <i class="bi bi-person-plus me-2"></i> Register Users
                            </a>
                        </li>
                        <li>
                            <a href="AddUserItem.aspx" class="nav-link text-white">
                                <i class="bi bi-box-seam me-2"></i> Add User Items
                            </a>
                        </li>
                        <li>
                            <a href="ListItems.aspx" class="nav-link text-white">
                                <i class="bi bi-list-check me-2"></i> Manage Listings
                            </a>
                        </li>
                        <li>
                            <a href="SellerPayout.aspx" class="nav-link text-white">
                                <i class="bi bi-cash-coin me-2"></i> Seller Payouts
                            </a>
                        </li>
                        <li>
                            <a href="BidderInvoice.aspx" class="nav-link text-white">
                                <i class="bi bi-receipt me-2"></i> Invoices
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 p-4">
                <h2>My Assistant Activity History</h2>
                <p class="text-muted">Track your recent administrative actions and tasks</p>

                <!-- Quick Stats -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card text-white bg-primary">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblUsersRegistered" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Users Registered</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-success">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblDocumentsReviewed" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Documents Reviewed</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-warning">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblItemsAdded" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Items Added</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-info">
                            <div class="card-body">
                                <h5 class="card-title"><asp:Label ID="lblPayoutsProcessed" runat="server" Text="0"></asp:Label></h5>
                                <p class="card-text">Payouts Processed</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Activity History -->
                <div class="card">
                    <div class="card-header">
                        <h5>Recent Activity Timeline</h5>
                    </div>
                    <div class="card-body">
                        <asp:GridView ID="gvActivityHistory" runat="server" AutoGenerateColumns="True" 
                            CssClass="table table-striped" EmptyDataText="No recent activity found.">
                        </asp:GridView>
                    </div>
                </div>

                <!-- Monthly Summary -->
                <div class="row mt-4">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header">
                                <h6>This Month's Summary</h6>
                            </div>
                            <div class="card-body">
                                <asp:Repeater ID="rptMonthlySummary" runat="server">
                                    <ItemTemplate>
                                        <div class="d-flex justify-content-between border-bottom py-2">
                                            <span><%# Eval("ActivityType") %></span>
                                            <span class="badge bg-primary"><%# Eval("Count") %></span>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header">
                                <h6>Quick Actions</h6>
                            </div>
                            <div class="card-body">
                                <asp:Button ID="btnReviewDocuments" runat="server" Text="Review Pending Documents" 
                                    CssClass="btn btn-warning w-100 mb-2" OnClick="btnReviewDocuments_Click" />
                                <asp:Button ID="btnAddUserItem" runat="server" Text="Add User Item" 
                                    CssClass="btn btn-success w-100 mb-2" OnClick="btnAddUserItem_Click" />
                                <asp:Button ID="btnProcessPayouts" runat="server" Text="Process Payouts" 
                                    CssClass="btn btn-info w-100" OnClick="btnProcessPayouts_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>