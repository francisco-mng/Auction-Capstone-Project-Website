<%@ Page Title="Verify Reset Code" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="VerifyResetCode.aspx.cs" Inherits="WebApplication1.VerifyResetCode" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">Enter Verification Code</h4>
                    </div>
                    <div class="card-body">
                        <p class="text-muted">Enter the 6-digit code sent to your email</p>

                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                        <!-- Email Display -->
                        <div class="alert alert-light mb-3">
                            <strong>Email:</strong> <asp:Literal ID="litEmail" runat="server" />
                        </div>

                        <!-- OTP Input -->
                        <div class="mb-3">
                            <label class="form-label">6-Digit Verification Code *</label>
                            <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control text-center fs-4" 
                                placeholder="123456" MaxLength="6" Required="true" />
                        </div>

                        <!-- Action Buttons -->
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnVerify" runat="server" Text="Verify Code" 
                                CssClass="btn btn-success btn-lg" OnClick="btnVerify_Click" />
                            <asp:Button ID="btnResend" runat="server" Text="Resend Code" 
                                CssClass="btn btn-outline-primary" OnClick="btnResend_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>