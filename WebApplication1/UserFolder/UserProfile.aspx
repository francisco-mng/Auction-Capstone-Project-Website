<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="WebApplication1.UserFolder.UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>My Profile</h2>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

        <div class="card">
            <div class="card-header">
                <h5>Personal Information</h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label"><strong>First Name</strong></label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label"><strong>Last Name</strong></label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label"><strong>Email Address</strong></label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#f8f9fa" />
                            <small class="text-muted">Email cannot be changed</small>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="form-label"><strong>Phone Number</strong></label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label"><strong>ID Number</strong></label>
                    <asp:TextBox ID="txtIDNumber" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#f8f9fa" />
                    <small class="text-muted">ID number cannot be changed</small>
                </div>

                <div class="form-group">
                    <label class="form-label"><strong>Physical Address</strong></label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                </div>

                <div class="form-group">
                    <label class="form-label"><strong>Registration Date</strong></label>
                    <asp:TextBox ID="txtRegistrationDate" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#f8f9fa" />
                </div>

                <!-- Update Button -->
                <asp:Button ID="btnUpdateProfile" runat="server" Text="Update Profile" 
                    CssClass="btn btn-primary" OnClick="btnUpdateProfile_Click" />
            </div>
        </div>
    </div>
</asp:Content>