<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="WebApplication1.ForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-4 col-lg-5 col-md-6">
                <div class="auth-card">
                    <div class="auth-header">
                        <div class="auth-icon">
                            <i class="fas fa-lock"></i>
                        </div>
                        <h2>Reset Your Password</h2>
                        <p class="text-light">Enter your email to verify your identity</p>
                    </div>
                    
                    <div class="auth-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                        <div class="form-group">
                            <label class="form-label">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-envelope"></i>
                                </span>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                    placeholder="Enter your registered email" TextMode="Email" Required="true" />
                            </div>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                                ErrorMessage="Please enter a valid email address" CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="auth-actions">
                            <asp:Button ID="btnSendOTP" runat="server" Text="Continue to Security Questions" 
                                CssClass="btn btn-primary btn-auth" OnClick="btnSendOTP_Click" OnClientClick="showLoading(this, 'Checking your account...')" />
                            <asp:Button ID="btnCancel" runat="server" Text="Back to Login" 
                                CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                        </div>
                    </div>
                    
                    <div class="auth-footer">
                        <p>Remember your password? <a href="Login.aspx" class="auth-link">Sign In</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Loading Overlay -->
    <div id="loadingOverlay" class="loading-overlay">
        <div class="loading-content">
            <div class="loading-spinner">
                <div class="spinner"></div>
            </div>
            <h4 id="loadingText">Just a moment...</h4>
            <p class="loading-subtitle">We're getting everything ready for you</p>
            <div class="loading-dots">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </div>

    <style>
        .auth-container {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            padding: 20px;
        }

        .auth-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 1;
        }

        .auth-card:hover {
            transform: translateY(-5px);
        }

        .auth-header {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 40px 30px 30px;
            text-align: center;
            position: relative;
        }

        .auth-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
            background-size: cover;
        }

        .auth-icon {
            width: 80px;
            height: 80px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2rem;
            position: relative;
            z-index: 2;
        }

        .auth-header h2 {
            margin: 0;
            font-weight: 700;
            font-size: 1.8rem;
            position: relative;
            z-index: 2;
        }

        .auth-body {
            padding: 40px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 8px;
            display: block;
        }

        .input-group {
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid #e2e8f0;
            transition: all 0.3s ease;
        }

        .input-group:focus-within {
            border-color: #2a5298;
            box-shadow: 0 0 0 3px rgba(42, 82, 152, 0.1);
        }

        .input-group-text {
            background: #f8fafc;
            border: none;
            color: #2a5298;
            padding: 12px 15px;
        }

        .form-control {
            border: none;
            padding: 12px 15px;
            font-size: 1rem;
        }

        .form-control:focus {
            box-shadow: none;
            background: transparent;
        }

        .btn-auth {
            width: 100%;
            padding: 12px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            border: none;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-auth:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(42, 82, 152, 0.3);
        }

        .btn-auth:active {
            transform: translateY(0);
        }

        .auth-actions {
            gap: 15px;
            display: flex;
            flex-direction: column;
        }

        .auth-footer {
            padding: 20px 40px;
            background: #f8fafc;
            text-align: center;
            border-top: 1px solid #e2e8f0;
        }

        .auth-link {
            color: #2a5298;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .auth-link:hover {
            color: #1e3c72;
            text-decoration: underline;
        }

        /* Loading Overlay Styles */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .loading-overlay.show {
            display: flex;
            opacity: 1;
        }

        .loading-content {
            text-align: center;
            color: white;
            transform: translateY(20px);
            transition: transform 0.5s ease;
        }

        .loading-overlay.show .loading-content {
            transform: translateY(0);
        }

        .loading-spinner {
            margin-bottom: 30px;
        }

        .spinner {
            width: 60px;
            height: 60px;
            border: 4px solid rgba(255,255,255,0.3);
            border-top: 4px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto;
        }

        .loading-content h4 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .loading-subtitle {
            opacity: 0.8;
            margin-bottom: 30px;
        }

        .loading-dots {
            display: flex;
            justify-content: center;
            gap: 8px;
        }

        .loading-dots span {
            width: 8px;
            height: 8px;
            background: rgba(255,255,255,0.6);
            border-radius: 50%;
            animation: bounce 1.4s infinite ease-in-out;
        }

        .loading-dots span:nth-child(1) { animation-delay: -0.32s; }
        .loading-dots span:nth-child(2) { animation-delay: -0.16s; }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes bounce {
            0%, 80%, 100% { transform: scale(0); }
            40% { transform: scale(1); }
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
        }
    </style>

    <script>
        function showLoading(button, message) {
            if (typeof message !== 'undefined') {
                document.getElementById('loadingText').textContent = message;
            }
            
            var overlay = document.getElementById('loadingOverlay');
            overlay.classList.add('show');
            
            // Add some random loading messages for variety
            var messages = [
                "Checking your account...",
                "Almost there...",
                "Getting things ready...",
                "Just a moment longer...",
                "Setting up security verification..."
            ];
            
            var currentIndex = 0;
            var messageInterval = setInterval(function() {
                currentIndex = (currentIndex + 1) % messages.length;
                document.getElementById('loadingText').textContent = messages[currentIndex];
            }, 3000);
            
            // Store interval so we can clear it when needed
            overlay.setAttribute('data-interval', messageInterval);
        }

        function hideLoading() {
            var overlay = document.getElementById('loadingOverlay');
            var interval = overlay.getAttribute('data-interval');
            if (interval) {
                clearInterval(interval);
            }
            overlay.classList.remove('show');
        }

        // Hide loading when page is fully loaded
        window.addEventListener('load', function() {
            setTimeout(hideLoading, 1000);
        });

        // Also hide loading if user goes back
        window.addEventListener('pageshow', function(event) {
            if (event.persisted) {
                hideLoading();
            }
        });
    </script>
</asp:Content>