<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="WebApplication1.ResetPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-4 col-lg-5 col-md-6">
                <div class="auth-card">
                    <div class="auth-header">
                        <div class="auth-icon">
                            <i class="fas fa-key"></i>
                        </div>
                        <h2>Create New Password</h2>
                        <p class="text-light">Choose a strong, secure password</p>
                    </div>
                    
                    <div class="auth-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                        <asp:Panel ID="pnlResetForm" runat="server" Visible="false">
                            <div class="form-group">
                                <label class="form-label">New Password</label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="fas fa-lock"></i>
                                    </span>
                                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" 
                                        placeholder="Enter new password" Required="true" onkeyup="checkPasswordStrength()" />
                                </div>
                                
                                <div class="password-strength mt-3">
                                    <div class="strength-header">
                                        <span>Password Strength</span>
                                        <span id="strengthText" class="strength-text">Weak</span>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div id="passwordStrengthBar" class="progress-bar" role="progressbar" style="width: 0%;"></div>
                                    </div>
                                    <div id="passwordRequirements" class="requirements-list">
                                        <div class="requirement" data-check="length">✓ 8+ characters</div>
                                        <div class="requirement" data-check="uppercase">✓ Uppercase letter</div>
                                        <div class="requirement" data-check="lowercase">✓ Lowercase letter</div>
                                        <div class="requirement" data-check="number">✓ Number</div>
                                        <div class="requirement" data-check="special">✓ Special character</div>
                                    </div>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Confirm New Password</label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="fas fa-lock"></i>
                                    </span>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" 
                                        placeholder="Confirm new password" Required="true" />
                                </div>
                                <asp:CompareValidator ID="cvPasswords" runat="server" ControlToValidate="txtConfirmPassword"
                                    ControlToCompare="txtNewPassword" Operator="Equal" Type="String"
                                    ErrorMessage="Passwords do not match" CssClass="text-danger small mt-2" Display="Dynamic" />
                            </div>

                            <div class="auth-actions">
                                <asp:Button ID="btnReset" runat="server" Text="Reset Password" 
                                    CssClass="btn btn-primary btn-auth" OnClick="btnReset_Click" OnClientClick="showLoading(this, 'Updating your password...')" />
                                <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                    CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                            </div>
                        </asp:Panel>

                        <!-- Success State -->
                        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" class="success-state">
                            <div class="success-icon">
                                <i class="fas fa-check-circle"></i>
                            </div>
                            <h3>Password Reset Successfully!</h3>
                            <p>Your password has been updated successfully. You will be redirected to login shortly.</p>
                            <div class="success-actions">
                                <a href="Login.aspx" class="btn btn-primary btn-auth">Go to Login</a>
                            </div>
                        </asp:Panel>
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
            <h4 id="loadingText">Updating your password...</h4>
            <p class="loading-subtitle">This will just take a moment</p>
            <div class="loading-dots">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </div>

    <style>
        .password-strength {
            background: #f8fafc;
            padding: 20px;
            border-radius: 12px;
            border: 2px solid #e2e8f0;
        }

        .strength-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            font-weight: 600;
            color: #2d3748;
        }

        .strength-text {
            font-size: 0.9rem;
            font-weight: 600;
        }

        .requirements-list {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
            margin-top: 15px;
        }

        .requirement {
            font-size: 0.8rem;
            color: #a0aec0;
            transition: all 0.3s ease;
        }

        .requirement.valid {
            color: #2a5298;
            font-weight: 500;
        }

        .progress {
            background: #e2e8f0;
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-bar {
            transition: all 0.3s ease;
            border-radius: 10px;
        }

        /* Success State */
        .success-state {
            text-align: center;
            padding: 20px 0;
        }

        .success-icon {
            font-size: 4rem;
            color: #2a5298;
            margin-bottom: 20px;
            animation: bounceIn 0.6s ease;
        }

        .success-state h3 {
            color: #2a5298;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .success-state p {
            color: #666;
            margin-bottom: 30px;
            font-size: 1.1rem;
        }

        @keyframes bounceIn {
            0% { transform: scale(0.3); opacity: 0; }
            50% { transform: scale(1.05); opacity: 1; }
            100% { transform: scale(1); }
        }
    </style>

    <script>
        function checkPasswordStrength() {
            var password = document.getElementById('<%= txtNewPassword.ClientID %>').value;
            var strengthBar = document.getElementById('passwordStrengthBar');
            var strengthText = document.getElementById('strengthText');
            var requirements = document.querySelectorAll('.requirement');

            var checks = {
                length: password.length >= 8,
                uppercase: /[A-Z]/.test(password),
                lowercase: /[a-z]/.test(password),
                number: /[0-9]/.test(password),
                special: /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
            };

            // Update requirement indicators
            requirements.forEach(req => {
                var checkType = req.getAttribute('data-check');
                if (checks[checkType]) {
                    req.classList.add('valid');
                    req.innerHTML = '✓ ' + req.textContent.substring(2);
                } else {
                    req.classList.remove('valid');
                    req.innerHTML = '✗ ' + req.textContent.substring(2);
                }
            });

            // Calculate strength
            var passedChecks = Object.values(checks).filter(Boolean).length;
            var strength = (passedChecks / 5) * 100;

            // Update progress bar and text
            strengthBar.style.width = strength + '%';

            if (strength < 40) {
                strengthBar.className = 'progress-bar bg-danger';
                strengthText.textContent = 'Weak';
                strengthText.className = 'strength-text text-danger';
            } else if (strength < 80) {
                strengthBar.className = 'progress-bar bg-warning';
                strengthText.textContent = 'Good';
                strengthText.className = 'strength-text text-warning';
            } else {
                strengthBar.className = 'progress-bar bg-success';
                strengthText.textContent = 'Strong';
                strengthText.className = 'strength-text text-success';
            }
        }

        // Loading functions
        function showLoading(button, message) {
            if (typeof message !== 'undefined') {
                document.getElementById('loadingText').textContent = message;
            }

            var overlay = document.getElementById('loadingOverlay');
            overlay.classList.add('show');

            var messages = [
                "Updating your password...",
                "Securing your account...",
                "Almost there...",
                "Just a moment...",
                "Finalizing changes..."
            ];

            var currentIndex = 0;
            var messageInterval = setInterval(function () {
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

        window.addEventListener('load', function () {
            setTimeout(hideLoading, 1000);
        });

        window.addEventListener('pageshow', function (event) {
            if (event.persisted) {
                hideLoading();
            }
        });
    </script>
</asp:Content>