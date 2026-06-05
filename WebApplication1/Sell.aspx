<%@ Page Title="Sell Item" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Sell.aspx.cs" Inherits="WebApplication1.Sell" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Sell Your Item</h2>
        
        <!-- Item Details -->
        <div class="mb-3">
            <label class="form-label">Item Name</label>
            <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Description</label>
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control" Rows="3"></asp:TextBox>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Starting Price (R)</label>
            <asp:TextBox ID="txtStartingPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" required="true"></asp:TextBox>
        </div>

        <!-- Image Upload -->
        <div class="mb-3">
            <label class="form-label">Upload Item Images</label>
            <asp:FileUpload ID="fileUploadImages" runat="server" CssClass="form-control" 
                          AllowMultiple="true" accept=".jpg,.jpeg,.png,.gif,.bmp,.webp" />
            <div class="form-text">You can select multiple images (JPG, PNG, GIF, BMP, WebP)</div>
        </div>

        <!-- Image Preview -->
        <div id="imagePreview" class="mb-3" style="display: none;">
            <label class="form-label">Selected Images Preview:</label>
            <div id="previewContainer" class="d-flex flex-wrap gap-2"></div>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Item for Approval" 
                   CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
        <asp:Label ID="lblMessage" runat="server" CssClass="text-success ms-2"></asp:Label>
    </div>

    <script>
        // Client-side image preview
        document.getElementById('<%= fileUploadImages.ClientID %>').addEventListener('change', function (e) {
            const previewContainer = document.getElementById('previewContainer');
            const imagePreview = document.getElementById('imagePreview');
            previewContainer.innerHTML = '';

            if (this.files.length > 0) {
                imagePreview.style.display = 'block';

                for (let i = 0; i < this.files.length; i++) {
                    const file = this.files[i];
                    if (file.type.startsWith('image/')) {
                        const reader = new FileReader();
                        reader.onload = function (e) {
                            const img = document.createElement('img');
                            img.src = e.target.result;
                            img.className = 'img-thumbnail';
                            img.style.width = '100px';
                            img.style.height = '100px';
                            img.style.objectFit = 'cover';
                            previewContainer.appendChild(img);
                        }
                        reader.readAsDataURL(file);
                    }
                }
            } else {
                imagePreview.style.display = 'none';
            }
        });
    </script>
</asp:Content>