<%@ Page Title="Manager Dashboard" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication1.ManagerFolder.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 bg-dark text-white p-0 sidebar">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <h4 class="text-center text-light mb-4 border-bottom pb-2">Manager Panel</h4>

                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Home.aspx" class="nav-link text-white active">
                                <i class="bi bi-speedometer2 me-2"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="PaymentApproval.aspx" class="nav-link text-white">
                                <i class="bi bi-check2-square me-2"></i> Payment Approvals
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="Reports.aspx" class="nav-link text-white">
                                <i class="bi bi-graph-up me-2"></i> Reports
                            </a>
                        </li>
                        
                        <!-- ADD THIS NEW LINK -->
    <li class="nav-item">
        <a href="RegisterAssistant.aspx" class="nav-link text-white">
            <i class="bi bi-person-plus me-2"></i> Register Assistant
        </a>
    </li>
                    </ul>


                    <hr class="text-light" />
                    <a href="~/Logout.aspx" class="btn btn-outline-light w-100 mt-3">Logout</a>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 p-4">
                <h2>Welcome, <asp:Label ID="lblManagerName" runat="server" Text=""></asp:Label>!</h2>
                <p>Select an option from the sidebar to get started.</p>
                <hr />
                <asp:Label ID="lblInfo" runat="server" Text="This is your manager dashboard overview." CssClass="text-muted"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>
