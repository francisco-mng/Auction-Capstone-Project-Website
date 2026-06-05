<%@ Page Title="Security Verification" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SecurityVerification.aspx.cs" Inherits="WebApplication1.SecurityVerification" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-4 col-lg-5 col-md-6">
                <div class="auth-card">
                    <div class="auth-header">
                        <div class="auth-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h2>Security Verification</h2>
                        <p class="text-light">Answer your security question to continue</p>
                    </div>
                    
                    <div class="auth-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                        <div class="security-question-container">
                            <div class="security-question">
                                <label class="form-label">Your Security Question</label>
                                <div class="question-display">
                                    <i class="fas fa-question-circle me-2"></i>
                                    <asp:Literal ID="litSecurityQuestion" runat="server" />
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Your Answer</label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="fas fa-key"></i>
                                    </span>
                                    <asp:TextBox ID="txtSecurityAnswer" runat="server" CssClass="form-control" 
                                        placeholder="Enter your answer" Required="true" />
                                </div>
                            </div>
                        </div>

                        <div class="auth-actions">
                            <asp:Button ID="btnVerify" runat="server" Text="Verify Identity" 
                                CssClass="btn btn-primary btn-auth" OnClick="btnVerify_Click" OnClientClick="showLoading(this, 'Verifying your answer...')" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Loading Overlay (same as above) -->
    <div id="loadingOverlay" class="loading-overlay">
        <div class="loading-content">
            <div class="loading-spinner">
                <div class="spinner"></div>
            </div>
            <h4 id="loadingText">Verifying your identity...</h4>
            <p class="loading-subtitle">This will just take a moment</p>
            <div class="loading-dots">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </div>

    <style>
        .security-question-container {
            background: #f8fafc;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
            border: 2px solid #e2e8f0;
        }

        .question-display {
            background: white;
            padding: 15px;
            border-radius: 10px;
            border-left: 4px solid #2a5298;
            font-weight: 500;
            color: #2d3748;
        }

        .btn-primary {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            border: none;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #2a5298 0%, #1e3c72 100%);
            transform: translateY(-2px);
        }
    </style>

    <script>
        // Same loading functions as above
        function showLoading(button, message) {
            if (typeof message !== 'undefined') {
                document.getElementById('loadingText').textContent = message;
            }
            
            var overlay = document.getElementById('loadingOverlay');
            overlay.classList.add('show');
            
            var messages = [
                "Verifying your answer...",
                "Checking security question...",
                "Almost there...",
                "Just a moment...",
                "Finalizing verification..."
            ];
            
            var currentIndex = 0;
            var messageInterval = setInterval(function() {
                currentIndex = (currentIndex + 1) % messages.length;
                document.getElementById('loadingText').textContent = messages[currentIndex];
            }, 3000);
            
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

        window.addEventListener('load', function() {
            setTimeout(hideLoading, 1000);
        });

        window.addEventListener('pageshow', function(event) {
            if (event.persisted) {
                hideLoading();
            }
        });
    </script>
</asp:Content>