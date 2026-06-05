<%@ Page Title="Assistant Dashboard" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication1.AssistantFolder.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <!-- Welcome Header -->
        <h2>Welcome, <%= Session["UserName"] ?? "Assistant" %>!</h2>
        <p>Here’s a quick summary of your available actions:</p>

        <!-- Sidebar Links -->
        <ul class="list-group mt-3">

            <li class="list-group-item">
    <a href="DocumentReview.aspx" class="text-decoration-none">
        Review Documents
    </a>
</li><li class="list-group-item">
    <a href="AssistantHistory.aspx" class="text-decoration-none">
        DashBoard History
    </a>
</li>
            <li class="list-group-item">
                <a href="RegisterUser.aspx" class="text-decoration-none">
                    Register Users
                </a>
            </li>
            <li class="list-group-item">
                <a href="ListItems.aspx" class="text-decoration-none">
                    Manage Item Listings
                </a>
            </li>
            <li class="list-group-item">
           <a href="AddUserItem.aspx" class="text-decoration-none">
                 Add Item Listings
           </a>
           </li>
            <li class="list-group-item">
                <a href="SellerPayout.aspx" class="text-decoration-none">
                    Seller Payouts
                </a>
            </li>
            <li class="list-group-item">
                <a href="BidderInvoice.aspx" class="text-decoration-none">
                    Invoices
                </a>
            </li>
        </ul>

        <!-- Generate Invoice Section -->
        <div class="mt-5">
            <h4>Invoice Management</h4>
            <asp:Button ID="btnGenerateInvoices" runat="server" CssClass="btn btn-primary"
                Text="Generate Invoices for Completed Auctions" OnClick="btnGenerateInvoices_Click" />
            <asp:Label ID="lblStatus" runat="server" CssClass="ms-3 fw-bold"></asp:Label>
        </div>

        <!-- Optional Tip -->
        <div class="alert alert-secondary mt-4">
            <strong>Tip:</strong> Use the links above to manage users, handle payouts, issue invoices, or view and approve item listings.
        </div>
    </div>
</asp:Content>
