<%@ Page Title="Staff Registration" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StaffSelfRegister.aspx.cs" Inherits="WebApplication1.StaffSelfRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <!-- Role Selection -->
                <div class="text-center mb-4" id="roleSelection" runat="server">
                    <h2>Staff Registration</h2>
                    <p class="lead">Choose your role to continue</p>
                    
                    <div class="row mt-4">
                        <div class="col-md-6 mb-3">
                            <div class="card h-100 shadow-sm">
                                <div class="card-body">
                                    <h5 class="card-title text-primary">Bid Manager</h5>
                                    <p class="card-text">Oversee auctions and manage staff</p>
                                    <asp:Button ID="btnSelectManager" runat="server" Text="Register as Manager" 
                                                CssClass="btn btn-primary" OnClick="btnSelectManager_Click" />
                                </div>
                            </div>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <div class="card h-100 shadow-sm">
                                <div class="card-body">
                                    <h5 class="card-title text-success">Bid Assistant</h5>
                                    <p class="card-text">Help manage users and process listings</p>
                                    <asp:Button ID="btnSelectAssistant" runat="server" Text="Register as Assistant" 
                                                CssClass="btn btn-success" OnClick="btnSelectAssistant_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Registration Form (Hidden by default) -->
                <div id="registrationForm" runat="server" visible="false">
                    <div class="text-center mb-4">
                        <h2 id="pageTitle" runat="server">Staff Registration</h2>
                        <p id="pageDescription" runat="server" class="text-muted"></p>
                    </div>

                    <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">First Name *</label>
                                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" Required="true" />
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Last Name *</label>
                                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" Required="true" />
                                    </div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Email Address *</label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" Required="true" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Contact Number *</label>
                                <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" Required="true" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Username *</label>
                                <asp:TextBox ID="txtLoginID" runat="server" CssClass="form-control" Required="true" />
                                <small class="text-muted">This will be your login username</small>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Password *</label>
                                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" Required="true" />
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Confirm Password *</label>
                                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" Required="true" />
                                    </div>
                                </div>
                            </div>

                            <asp:HiddenField ID="hdnRegistrationType" runat="server" />

                            <div class="d-grid">
                                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-primary btn-lg" OnClick="btnRegister_Click" />
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-3">
                       <a href="StaffSelfRegister.aspx" class="btn btn-outline-secondary">
    ← Back to Role Selection
</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>