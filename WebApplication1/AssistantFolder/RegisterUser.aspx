<%@ Page Title="Assistant - User Registration" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="RegisterUser.aspx.cs" 
    Inherits="WebApplication1.AssistantFolder.UserRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container-fluid auth-container">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-xl-8 col-lg-10">
                <div class="auth-card">
                    <div class="auth-header">
                        <div class="auth-icon">
                            <i class="fas fa-user-plus"></i>
                        </div>
                        <h2>Create Your Account</h2>
                        <p class="text-light">Join TradeHouse Auctions and start bidding today</p>
                    </div>
                    
                    <div class="auth-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible" Visible="false" />

                        <!-- Personal Information -->
                        <div class="section-header">
                            <h5><i class="fas fa-user me-2"></i>Personal Information</h5>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">First Name *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-user"></i>
                                        </span>
                                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" 
                                            placeholder="Enter your first name" MaxLength="50" 
                                            onkeypress="return isNameKey(event)" />
                                    </div>
                                    <small class="text-muted">Letters only, no numbers or special characters</small>
                                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName"
                                        ErrorMessage="First name is required" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvFirstName" runat="server" ControlToValidate="txtFirstName"
                                        ErrorMessage="Please enter a valid first name (letters only, 2-50 characters)" 
                                        CssClass="text-danger small" Display="Dynamic" OnServerValidate="ValidateFirstName" 
                                        ValidateEmptyText="false" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Last Name *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-user"></i>
                                        </span>
                                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" 
                                            placeholder="Enter your last name" MaxLength="50" 
                                            onkeypress="return isNameKey(event)" />
                                    </div>
                                    <small class="text-muted">Letters only, no numbers or special characters</small>
                                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName"
                                        ErrorMessage="Last name is required" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvLastName" runat="server" ControlToValidate="txtLastName"
                                        ErrorMessage="Please enter a valid last name (letters only, 2-50 characters)" 
                                        CssClass="text-danger small" Display="Dynamic" OnServerValidate="ValidateLastName" 
                                        ValidateEmptyText="false" />
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">South African ID Number *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-id-card"></i>
                                        </span>
                                        <asp:TextBox ID="txtIDNumber" runat="server" CssClass="form-control" 
                                            placeholder="Enter 13-digit ID number" MaxLength="13" 
                                            onkeypress="return isNumberKey(event)" />
                                    </div>
                                    <small class="text-muted">13-digit ID number without spaces</small>
                                    <asp:RequiredFieldValidator ID="rfvIDNumber" runat="server" ControlToValidate="txtIDNumber"
                                        ErrorMessage="ID number is required" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvIDNumber" runat="server" ControlToValidate="txtIDNumber"
                                        ErrorMessage="Invalid South African ID number" CssClass="text-danger small" Display="Dynamic" 
                                        OnServerValidate="ValidateIDNumber" ValidateEmptyText="false" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Contact Number *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-phone"></i>
                                        </span>
                                        <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" 
                                            placeholder="+27 12 345 6789" MaxLength="15" 
                                            onkeypress="return isPhoneNumberKey(event)" />
                                    </div>
                                    <small class="text-muted">Format: +27 12 345 6789</small>
                                    <asp:RequiredFieldValidator ID="rfvContact" runat="server" ControlToValidate="txtContact"
                                        ErrorMessage="Contact number is required" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvContact" runat="server" ControlToValidate="txtContact"
                                        ErrorMessage="Invalid South African phone number" CssClass="text-danger small" Display="Dynamic"
                                        OnServerValidate="ValidatePhoneNumber" ValidateEmptyText="false" />
                                </div>
                            </div>
                        </div>

                        <!-- Contact Information -->
                        <div class="section-header mt-4">
                            <h5><i class="fas fa-envelope me-2"></i>Contact Information</h5>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Email Address *</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-envelope"></i>
                                </span>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" 
                                    placeholder="Enter your email address" MaxLength="100" />
                            </div>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required" CssClass="text-danger small" Display="Dynamic" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                                ErrorMessage="Please enter a valid email address" CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Physical Address *</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-home"></i>
                                </span>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" 
                                    placeholder="Enter your complete physical address" TextMode="MultiLine" Rows="3" MaxLength="200" />
                            </div>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress"
                                ErrorMessage="Address is required" CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <!-- Security -->
                        <div class="section-header mt-4">
                            <h5><i class="fas fa-lock me-2"></i>Security</h5>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Password *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" 
                                            placeholder="Create password" onkeyup="checkPasswordStrength()" />
                                    </div>
                                    <div class="password-strength mt-2">
                                        <div class="strength-header">
                                            <span>Password Strength</span>
                                            <span id="strengthText" class="strength-text">Weak</span>
                                        </div>
                                        <div class="progress" style="height: 6px;">
                                            <div id="passwordStrengthBar" class="progress-bar" role="progressbar" style="width: 0%;"></div>
                                        </div>
                                        <div id="passwordRequirements" class="requirements-list">
                                            <div class="requirement" data-check="length">8+ characters</div>
                                            <div class="requirement" data-check="uppercase">Uppercase letter</div>
                                            <div class="requirement" data-check="lowercase">Lowercase letter</div>
                                            <div class="requirement" data-check="number">Number</div>
                                            <div class="requirement" data-check="special">Special character</div>
                                        </div>
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                                        ErrorMessage="Password is required" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvPassword" runat="server" ControlToValidate="txtPassword"
                                        ErrorMessage="Password must be at least 8 characters" CssClass="text-danger small" Display="Dynamic"
                                        OnServerValidate="ValidatePassword" ValidateEmptyText="false" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Confirm Password *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" 
                                            placeholder="Confirm password" />
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword"
                                        ErrorMessage="Please confirm your password" CssClass="text-danger small" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvPasswords" runat="server" ControlToValidate="txtConfirmPassword"
                                        ControlToCompare="txtPassword" Operator="Equal" Type="String"
                                        ErrorMessage="Passwords do not match" CssClass="text-danger small" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <!-- Security Questions -->
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Security Question *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-shield-alt"></i>
                                        </span>
                                        <asp:DropDownList ID="ddlSecurityQuestion" runat="server" CssClass="form-control">
                                            <asp:ListItem Value="">-- Select Security Question --</asp:ListItem>
                                            <asp:ListItem Value="pet">What was the name of your first pet?</asp:ListItem>
                                            <asp:ListItem Value="city">What city were you born in?</asp:ListItem>
                                            <asp:ListItem Value="school">What was your primary school name?</asp:ListItem>
                                            <asp:ListItem Value="mother">What is your mother's maiden name?</asp:ListItem>
                                            <asp:ListItem Value="car">What was your first car model?</asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvSecurityQuestion" runat="server" ControlToValidate="ddlSecurityQuestion"
                                        ErrorMessage="Security question is required" CssClass="text-danger small" Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label">Security Answer *</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-key"></i>
                                        </span>
                                        <asp:TextBox ID="txtSecurityAnswer" runat="server" CssClass="form-control" 
                                            placeholder="Enter your answer" MaxLength="100" />
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvSecurityAnswer" runat="server" ControlToValidate="txtSecurityAnswer"
                                        ErrorMessage="Security answer is required" CssClass="text-danger small" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <!-- Document Upload -->
                        <div class="section-header mt-4">
                            <h5><i class="fas fa-file-upload me-2"></i>Document Verification</h5>
                        </div>

                        <div class="form-group">
                            <label class="form-label">ID Document Upload *</label>
                            <div class="file-upload-area">
                                <asp:FileUpload ID="fuIDDocument" runat="server" CssClass="form-control" 
                                    onchange="previewFile(this)" accept=".pdf,.jpg,.jpeg,.png,.ppt,.pptx" />
                                <small class="text-muted">Upload a clear copy of your ID document (PDF, JPG, PNG, PPT, PPTX) - Max 5MB</small>
                                
                                <!-- File Preview -->
                                <div id="documentPreview" class="document-preview">
                                    <p><strong>Preview:</strong></p>
                                    <div id="filePreviewContainer" class="file-preview-container">
                                        <!-- Preview content will go here -->
                                    </div>
                                    <p id="fileMeta" class="file-meta"></p>
                                    <button type="button" id="clearPreviewBtn" class="btn btn-sm btn-outline-secondary mt-2" onclick="clearPreview()">Clear Selection</button>
                                </div>
                            </div>
                            <asp:CustomValidator ID="cvFileUpload" runat="server" 
                                ErrorMessage="Please upload a valid ID document" CssClass="text-danger small" Display="Dynamic"
                                OnServerValidate="ValidateFileUpload" />
                        </div>

                        <!-- Terms and Conditions -->
                        <div class="form-group terms-section">
                            <div class="form-check">
                                <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label">
    I accept the <a href="Terms.aspx" target="_blank" class="terms-link" onclick="openTermsInNewTab()">Terms and Conditions</a> 
    and <a href="Privacy.aspx" target="_blank" class="terms-link" onclick="openTermsInNewTab()">Privacy Policy</a> *
</label>
                            </div>
                            <asp:CustomValidator ID="cvTerms" runat="server" 
                                ErrorMessage="You must accept the terms and conditions" CssClass="text-danger small" Display="Dynamic"
                                OnServerValidate="ValidateTerms" />
                        </div>

                        <!-- Action Buttons -->
                        <div class="auth-actions">
                            <asp:Button ID="btnRegister" runat="server" Text="Create Account" 
                                CssClass="btn btn-primary btn-auth" OnClick="btnRegister_Click" 
                                OnClientClick="saveFormData(); return true;" CausesValidation="true" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" 
                                CausesValidation="false" />
                        </div>

                        <div class="auth-footer">
                            <p>Already have an account? <a href="Login.aspx" class="auth-link">Login here</a></p>
                        </div>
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
            <h4 id="loadingText">Creating your account...</h4>
            <p class="loading-subtitle">This will just take a moment</p>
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
        }
        .auth-header {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 40px 30px 30px;
            text-align: center;
        }
        .auth-body {
            padding: 40px;
        }
        .input-group {
            border-radius: 12px;
            border: 2px solid #e2e8f0;
        }
        .is-invalid {
            border-color: #dc3545 !important;
        }
        /* REMOVED .is-valid styles to eliminate green checkmarks */
        .requirement.valid {
            color: #48bb78;
            font-weight: 500;
        }
        .file-upload-area {
            background: #f8fafc;
            padding: 20px;
            border-radius: 12px;
            border: 2px dashed #e2e8f0;
        }
        .document-preview {
            display: none;
            margin-top: 15px;
            padding: 15px;
            background: white;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }
        .file-preview-container {
            border: 1px solid #ddd;
            padding: 10px;
            border-radius: 4px;
            min-height: 100px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .file-meta {
            margin-top: 8px;
            font-size: 0.9rem;
            color: #555;
        }
    </style>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    var currentObjectUrl = null;

    // Only allow numbers for ID field
    function isNumberKey(evt) {
        var charCode = (evt.which) ? evt.which : evt.keyCode;
        if (charCode > 31 && (charCode < 48 || charCode > 57)) {
            return false;
        }
        return true;
    }

    // Allow numbers, plus, space, and hyphen for phone
    function isPhoneNumberKey(evt) {
        var charCode = (evt.which) ? evt.which : evt.keyCode;
        if ((charCode >= 48 && charCode <= 57) ||
            charCode === 43 ||
            charCode === 32 ||
            charCode === 45 ||
            charCode === 8 ||
            charCode === 9) {
            return true;
        }
        return false;
    }

    // Only allow letters, spaces, hyphens, and apostrophes for name fields
    function isNameKey(evt) {
        var charCode = (evt.which) ? evt.which : evt.keyCode;
        if ((charCode >= 65 && charCode <= 90) ||
            (charCode >= 97 && charCode <= 122) ||
            charCode === 32 ||
            charCode === 45 ||
            charCode === 39 ||
            charCode === 8 ||
            charCode === 9) {
            return true;
        }
        return false;
    }

    // Password strength checker - NO TICKS
    function checkPasswordStrength() {
        var password = document.getElementById('<%= txtPassword.ClientID %>').value;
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

        // Update requirement indicators - NO TICKS
        requirements.forEach(req => {
            var checkType = req.getAttribute('data-check');
            if (checks[checkType]) {
                req.classList.add('valid');
            } else {
                req.classList.remove('valid');
            }
        });

        var passedChecks = Object.values(checks).filter(Boolean).length;
        var strength = (passedChecks / 5) * 100;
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

        // Auto-save when password changes
        autoSaveFormData();
    }

    // File preview function
    function previewFile(inputElement) {
        var file = inputElement.files[0];
        var container = document.getElementById('filePreviewContainer');
        var meta = document.getElementById('fileMeta');
        var previewSection = document.getElementById('documentPreview');
        var clearBtn = document.getElementById('clearPreviewBtn');

        // Clear existing preview
        container.innerHTML = '';
        meta.textContent = '';
        if (currentObjectUrl) {
            URL.revokeObjectURL(currentObjectUrl);
            currentObjectUrl = null;
        }

        if (!file) {
            previewSection.style.display = 'none';
            clearBtn.style.display = 'none';
            return;
        }

        // Show meta info
        var fileSizeKB = Math.round(file.size / 1024);
        meta.textContent = 'Selected: ' + file.name + ' (' + fileSizeKB + ' KB)';

        // Validate file size
        if (file.size > 5 * 1024 * 1024) {
            meta.innerHTML += ' <span class="text-danger">(File too large - max 5MB)</span>';
            previewSection.style.display = 'block';
            clearBtn.style.display = 'inline-block';
            return;
        }

        var ext = file.name.split('.').pop().toLowerCase();
        var objectUrl = URL.createObjectURL(file);
        currentObjectUrl = objectUrl;

        // Image types
        if (file.type.match('image.*')) {
            var img = document.createElement('img');
            img.src = objectUrl;
            img.alt = "Document Preview";
            img.style.maxWidth = "100%";
            img.style.maxHeight = "200px";
            img.style.objectFit = "contain";
            container.appendChild(img);
        }
        // PDF
        else if (file.type === "application/pdf" || ext === 'pdf') {
            var embed = document.createElement('embed');
            embed.src = objectUrl;
            embed.type = "application/pdf";
            embed.width = "100%";
            embed.height = "300px";
            container.appendChild(embed);
        }
        // PowerPoint or other
        else {
            var p = document.createElement('p');
            p.textContent = 'Preview not available for this file type.';
            p.className = 'text-muted';
            container.appendChild(p);

            var a = document.createElement('a');
            a.href = objectUrl;
            a.textContent = 'Download file to view';
            a.target = '_blank';
            a.className = 'btn btn-sm btn-outline-primary mt-2';
            container.appendChild(a);
        }

        previewSection.style.display = 'block';
        clearBtn.style.display = 'inline-block';

        // Auto-save when file is selected
        autoSaveFormData();
    }

    function clearPreview() {
        var input = document.getElementById('<%= fuIDDocument.ClientID %>');
        if (input) {
            input.value = "";
        }
        var container = document.getElementById('filePreviewContainer');
        container.innerHTML = '';
        document.getElementById('fileMeta').textContent = '';
        document.getElementById('documentPreview').style.display = 'none';
        document.getElementById('clearPreviewBtn').style.display = 'none';

        if (currentObjectUrl) {
            URL.revokeObjectURL(currentObjectUrl);
            currentObjectUrl = null;
        }

        // Auto-save when file is cleared
        autoSaveFormData();
    }

    // AUTO-SAVE FORM DATA AS USER TYPES
    function autoSaveFormData() {
        var formData = {
            firstName: document.getElementById('<%= txtFirstName.ClientID %>').value,
            lastName: document.getElementById('<%= txtLastName.ClientID %>').value,
            idNumber: document.getElementById('<%= txtIDNumber.ClientID %>').value,
            email: document.getElementById('<%= txtEmail.ClientID %>').value,
            contact: document.getElementById('<%= txtContact.ClientID %>').value,
            address: document.getElementById('<%= txtAddress.ClientID %>').value,
            password: document.getElementById('<%= txtPassword.ClientID %>').value,
            confirmPassword: document.getElementById('<%= txtConfirmPassword.ClientID %>').value,
            securityAnswer: document.getElementById('<%= txtSecurityAnswer.ClientID %>').value,
            securityQuestion: document.getElementById('<%= ddlSecurityQuestion.ClientID %>').value,
            termsAccepted: document.getElementById('<%= chkTerms.ClientID %>').checked
        };

        // Store in localStorage (persists even when leaving the page)
        localStorage.setItem('registerFormData', JSON.stringify(formData));
    }

    // RESTORE FORM DATA ON PAGE LOAD
    function restoreFormData() {
        var savedData = localStorage.getItem('registerFormData');
        if (savedData) {
            var formData = JSON.parse(savedData);
            document.getElementById('<%= txtFirstName.ClientID %>').value = formData.firstName || '';
            document.getElementById('<%= txtLastName.ClientID %>').value = formData.lastName || '';
            document.getElementById('<%= txtIDNumber.ClientID %>').value = formData.idNumber || '';
            document.getElementById('<%= txtEmail.ClientID %>').value = formData.email || '';
            document.getElementById('<%= txtContact.ClientID %>').value = formData.contact || '';
            document.getElementById('<%= txtAddress.ClientID %>').value = formData.address || '';
            document.getElementById('<%= txtPassword.ClientID %>').value = formData.password || '';
            document.getElementById('<%= txtConfirmPassword.ClientID %>').value = formData.confirmPassword || '';
            document.getElementById('<%= txtSecurityAnswer.ClientID %>').value = formData.securityAnswer || '';
            
            if (formData.securityQuestion) {
                document.getElementById('<%= ddlSecurityQuestion.ClientID %>').value = formData.securityQuestion;
            }
            
            if (formData.termsAccepted) {
                document.getElementById('<%= chkTerms.ClientID %>').checked = true;
            }
            
            // Update password strength display if password exists
            if (formData.password) {
                checkPasswordStrength();
            }
        }
    }

    // CLEAR FORM DATA ON SUCCESSFUL REGISTRATION
    function clearStoredFormData() {
        localStorage.removeItem('registerFormData');
    }

    // SAVE FORM DATA BEFORE SUBMISSION (as backup)
    function saveFormData() {
        autoSaveFormData(); // Just call the auto-save function
        return true; // Allow form submission
    }

    // Set up auto-save on all input fields
    function setupAutoSave() {
        var inputs = document.querySelectorAll('input, select, textarea');
        inputs.forEach(function(input) {
            input.addEventListener('input', autoSaveFormData);
            input.addEventListener('change', autoSaveFormData);
        });
        
        // Special handling for checkbox
        var termsCheckbox = document.getElementById('<%= chkTerms.ClientID %>');
        if (termsCheckbox) {
            termsCheckbox.addEventListener('change', autoSaveFormData);
        }
        
        // Special handling for dropdown
        var securityDropdown = document.getElementById('<%= ddlSecurityQuestion.ClientID %>');
        if (securityDropdown) {
            securityDropdown.addEventListener('change', autoSaveFormData);
        }
    }

    // Open terms links in new tab to prevent page navigation
    function openTermsInNewTab() {
        var termsLinks = document.querySelectorAll('.terms-link');
        termsLinks.forEach(function(link) {
            link.setAttribute('target', '_blank');
            link.setAttribute('rel', 'noopener noreferrer');
        });
    }

    // Restore data when page loads and set up auto-save
    document.addEventListener('DOMContentLoaded', function() {
        restoreFormData();
        setupAutoSave();
        openTermsInNewTab();
        
        // Show a message if there's saved data
        var savedData = localStorage.getItem('registerFormData');
        if (savedData) {
            console.log('Form data restored from previous session');
        }
    });

    // Clear stored data when cancel button is clicked
    document.getElementById('<%= btnCancel.ClientID %>').addEventListener('click', function () {
        localStorage.removeItem('registerFormData');
    });
</script>
</asp:Content>
