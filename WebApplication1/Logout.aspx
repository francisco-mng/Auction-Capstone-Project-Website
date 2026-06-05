<%@ Page Title="Logout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="WebApplication1.Logout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-4 col-lg-5 col-md-6">
                <div class="auth-card">
                    <div class="auth-body text-center">
                        <div class="logout-icon">
                            <i class="fas fa-sign-out-alt"></i>
                        </div>
                        <h3>Signing Out...</h3>
                        <p class="text-muted">You are being securely signed out of your account.</p>
                        <div class="loading-spinner-small mt-4">
                            <div class="spinner"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .logout-icon {
            font-size: 4rem;
            color: #2a5298;
            margin-bottom: 20px;
        }

        .loading-spinner-small .spinner {
            width: 40px;
            height: 40px;
            border: 3px solid #e2e8f0;
            border-top: 3px solid #2a5298;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto;
        }

        .auth-body.text-center {
            padding: 60px 40px;
        }
    </style>
</asp:Content>