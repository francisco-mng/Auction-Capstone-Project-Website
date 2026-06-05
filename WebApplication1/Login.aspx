<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication1.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-4 col-lg-5 col-md-6">
                <div class="auth-card">
                    <div class="auth-header">
                        <div class="auth-icon">
                            <i class="fas fa-sign-in-alt"></i>
                        </div>
                        <h2>Welcome Back</h2>
                        <p class="text-muted">Sign in to your TradeHouse Auctions account</p>
                    </div>
                    
                    <div class="auth-body">
                        <!-- Error Message - Full width -->
                        <div class="alert-container">
                            <asp:Label ID="lblMessage" runat="server" CssClass="alert-message" Visible="false" />
                        </div>

                        <div class="form-group" id="emailGroup" runat="server">
                            <label class="form-label">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-envelope"></i>
                                </span>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" 
                                    placeholder="Enter your email address" Required="true" />
                            </div>
                        </div>

                        <div class="form-group" id="passwordGroup" runat="server">
                            <label class="form-label">Password</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-lock"></i>
                                </span>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" 
                                    placeholder="Enter your password" Required="true" />
                            </div>
                            <div class="password-actions">
                                <a href="ForgotPassword.aspx" class="forgot-password-link">
                                    <i class="fas fa-key me-1"></i>Forgot Password?
                                </a>
                            </div>
                        </div>

                        <div class="auth-actions">
                            <asp:Button ID="btnLogin" runat="server" Text="Sign In" 
                                CssClass="btn btn-primary btn-auth" OnClick="btnLogin_Click" />
                        </div>

                        <div class="auth-divider">
                            <span>New to TradeHouse?</span>
                        </div>

                        <div class="auth-footer-actions">
                            <a href="Register.aspx" class="btn btn-outline-primary btn-register">
                                <i class="fas fa-user-plus me-2"></i>Create New Account
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .auth-container {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            padding: 20px;
        }

        .auth-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            overflow: hidden;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 1;
            border: 1px solid #e2e8f0;
            width: 100%;
        }

        .auth-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.12);
        }

        .auth-header {
            background: white;
            color: #1a202c;
            padding: 40px 30px 30px;
            text-align: center;
            position: relative;
            border-bottom: 1px solid #f1f5f9;
        }

        .auth-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(241,245,249,0.8)"/></svg>');
            background-size: cover;
        }

        .auth-icon {
            width: 80px;
            height: 80px;
            background: #1e40af;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2rem;
            position: relative;
            z-index: 2;
            color: white;
        }

        .auth-header h2 {
            margin: 0;
            font-weight: 700;
            font-size: 1.8rem;
            position: relative;
            z-index: 2;
            color: #1a202c;
        }

        .auth-header p {
            margin: 10px 0 0;
            color: #64748b;
            position: relative;
            z-index: 2;
        }

        .auth-body {
            padding: 40px;
            background: white;
        }

        /* Fixed Alert Container - Full width */
        .alert-container {
            margin: -20px -40px 20px -40px;
            padding: 0 40px;
        }

        .alert-message {
            display: block;
            width: 100%;
            border-radius: 0;
            border: none;
            padding: 15px 20px;
            margin: 0;
            font-size: 0.95rem;
            font-weight: 500;
            line-height: 1.4;
            text-align: center;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-danger {
            background: #fef2f2;
            color: #dc2626;
            border-bottom: 2px solid #dc2626;
        }

        .alert-success {
            background: #f0fdf4;
            color: #16a34a;
            border-bottom: 2px solid #16a34a;
        }

        /* Error field highlighting */
        .error-field {
            border-color: #dc2626 !important;
            box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.1) !important;
        }

        .error-label {
            color: #dc2626 !important;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
            display: block;
            font-size: 0.95rem;
            transition: color 0.3s ease;
        }

        .input-group {
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid #d1d5db;
            transition: all 0.3s ease;
            background: white;
        }

        .input-group:focus-within {
            border-color: #1e40af;
            box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
        }

        .input-group-text {
            background: #f8fafc;
            border: none;
            color: #64748b;
            padding: 12px 15px;
            border-right: 1px solid #e5e7eb;
            transition: all 0.3s ease;
        }

        .input-group.error-field .input-group-text {
            background: #fef2f2;
            color: #dc2626;
            border-right-color: #fca5a5;
        }

        .form-control {
            border: none;
            padding: 12px 15px;
            font-size: 1rem;
            background: white;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            box-shadow: none;
            background: white;
        }

        .form-control::placeholder {
            color: #9ca3af;
        }

        .password-actions {
            display: flex;
            justify-content: flex-end;
            margin-top: 8px;
        }

        .forgot-password-link {
            color: #1e40af;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .forgot-password-link:hover {
            color: #1e3a8a;
            text-decoration: underline;
        }

        .btn-auth {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1rem;
            border: none;
            background: #1e40af;
            color: white;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-auth:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(30, 64, 175, 0.3);
            background: #1e3a8a;
        }

        .btn-auth:active {
            transform: translateY(0);
        }

        .auth-actions {
            margin-bottom: 25px;
        }

        .auth-divider {
            text-align: center;
            margin: 25px 0;
            position: relative;
        }

        .auth-divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #e5e7eb;
        }

        .auth-divider span {
            background: white;
            padding: 0 15px;
            color: #64748b;
            font-size: 0.9rem;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            font-weight: 600;
            border: 2px solid #1e40af;
            color: #1e40af;
            background: transparent;
            transition: all 0.3s ease;
        }

        .btn-register:hover {
            background: #1e40af;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(30, 64, 175, 0.3);
        }

        @media (max-width: 768px) {
            .auth-container {
                padding: 10px;
            }
            
            .auth-body {
                padding: 30px 20px;
            }
            
            .auth-header {
                padding: 30px 20px 20px;
            }
            
            .alert-container {
                margin: -20px -20px 20px -20px;
                padding: 0 20px;
            }
        }
    </style>

    <script>
        // Enhanced input interactions
        document.addEventListener('DOMContentLoaded', function () {
            const inputs = document.querySelectorAll('.form-control');
            inputs.forEach(input => {
                input.addEventListener('focus', function () {
                    this.parentElement.classList.add('focused');
                    // Remove error styling when user starts typing
                    this.parentElement.classList.remove('error-field');
                    const label = this.closest('.form-group').querySelector('.form-label');
                    if (label) label.classList.remove('error-label');
                });

                input.addEventListener('blur', function () {
                    if (this.value === '') {
                        this.parentElement.classList.remove('focused');
                    }
                });

                // Add initial state check
                if (input.value !== '') {
                    input.parentElement.classList.add('focused');
                }
            });
        });

        // Function to highlight error fields
        function highlightErrorField(fieldType) {
            const emailGroup = document.getElementById('<%= emailGroup.ClientID %>');
            const passwordGroup = document.getElementById('<%= passwordGroup.ClientID %>');
            const emailInput = document.getElementById('<%= txtEmail.ClientID %>');
            const passwordInput = document.getElementById('<%= txtPassword.ClientID %>');

            // Reset all fields first
            [emailGroup, passwordGroup].forEach(group => {
                if (group) {
                    const inputGroup = group.querySelector('.input-group');
                    const label = group.querySelector('.form-label');
                    if (inputGroup) inputGroup.classList.remove('error-field');
                    if (label) label.classList.remove('error-label');
                }
            });

            // Highlight specific field based on error type
            if (fieldType === 'email' && emailGroup) {
                const inputGroup = emailGroup.querySelector('.input-group');
                const label = emailGroup.querySelector('.form-label');
                if (inputGroup) inputGroup.classList.add('error-field');
                if (label) label.classList.add('error-label');
                if (emailInput) emailInput.focus();
            } else if (fieldType === 'password' && passwordGroup) {
                const inputGroup = passwordGroup.querySelector('.input-group');
                const label = passwordGroup.querySelector('.form-label');
                if (inputGroup) inputGroup.classList.add('error-field');
                if (label) label.classList.add('error-label');
                if (passwordInput) passwordInput.focus();
            } else if (fieldType === 'both') {
                // Highlight both fields
                [emailGroup, passwordGroup].forEach(group => {
                    if (group) {
                        const inputGroup = group.querySelector('.input-group');
                        const label = group.querySelector('.form-label');
                        if (inputGroup) inputGroup.classList.add('error-field');
                        if (label) label.classList.add('error-label');
                    }
                });
                if (emailInput) emailInput.focus();
            }
        }
    </script>
</asp:Content>