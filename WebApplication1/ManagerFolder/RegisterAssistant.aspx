<%@ Page Title="Register Assistant" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RegisterAssistant.aspx.cs" Inherits="WebApplication1.ManagerFolder.RegisterAssistant" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="text-center mb-4">
                    <h2>Register New Assistant</h2>
                    <p class="lead">Add a new bid assistant to the system</p>
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">Assistant Information</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">First Name *</label>
                                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" Required="true" />
                                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                                        ControlToValidate="txtFirstName" ErrorMessage="First name is required" 
                                        CssClass="text-danger" Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Last Name *</label>
                                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" Required="true" />
                                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                                        ControlToValidate="txtLastName" ErrorMessage="Last name is required" 
                                        CssClass="text-danger" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email Address *</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" Required="true" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                ControlToValidate="txtEmail" ErrorMessage="Email is required" 
                                CssClass="text-danger" Display="Dynamic" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                ControlToValidate="txtEmail" ErrorMessage="Invalid email format"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                CssClass="text-danger" Display="Dynamic" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Username *</label>
                            <asp:TextBox ID="txtLoginID" runat="server" CssClass="form-control" Required="true" />
                            <small class="text-muted">This will be the assistant's login username</small>
                            <asp:RequiredFieldValidator ID="rfvLoginID" runat="server" 
                                ControlToValidate="txtLoginID" ErrorMessage="Username is required" 
                                CssClass="text-danger" Display="Dynamic" />
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Password *</label>
                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" Required="true" />
                                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                                        ControlToValidate="txtPassword" ErrorMessage="Password is required" 
                                        CssClass="text-danger" Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Confirm Password *</label>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" Required="true" />
                                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                                        ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm password" 
                                        CssClass="text-danger" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvPasswords" runat="server" 
                                        ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword"
                                        ErrorMessage="Passwords do not match" CssClass="text-danger" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnRegister" runat="server" Text="Register Assistant" 
                                CssClass="btn btn-primary btn-lg" OnClick="btnRegister_Click" />
                            <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/ManagerFolder/Home.aspx" 
                                CssClass="btn btn-outline-secondary">← Back to Dashboard</asp:HyperLink>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>