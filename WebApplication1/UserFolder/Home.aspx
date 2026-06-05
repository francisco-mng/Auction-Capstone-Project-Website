<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication1.UserFolder.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 bg-dark text-white p-0 sidebar">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <h4 class="text-center text-light mb-4 border-bottom pb-2">User Panel</h4>

                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Home.aspx" class="nav-link text-white active">
                                <i class="bi bi-speedometer2 me-2"></i> Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="AuctionDashboard.aspx" class="nav-link text-white">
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
                <h2>Welcome, <asp:Label ID="lblUserName" runat="server"></asp:Label>!</h2>
                <p>Select an option from the sidebar to get started.</p>
            </div>
        </div>
    </div>
</asp:Content>