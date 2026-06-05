<%@ Page Title="Upload Photos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UploadPhotos.aspx.cs" Inherits="WebApplication1.AssistantFolder.UploadPhotos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-3">
        <h2>Upload Photos for Item: <asp:Label ID="lblItemName" runat="server" CssClass="fw-bold"></asp:Label></h2>

        <div class="mb-3">
            <asp:FileUpload ID="fuPhoto" runat="server" CssClass="form-control" />
        </div>

        <div id="previewContainer" class="mb-3"></div>

        <asp:Button ID="btnUpload" runat="server" Text="Upload Photo" CssClass="btn btn-success" OnClick="btnUpload_Click" />

        <asp:Label ID="lblMessage" runat="server" CssClass="mt-2" Visible="false"></asp:Label>

        <hr />

        <h4>Uploaded Photos</h4>
        <asp:GridView ID="gvPhotos" runat="server" AutoGenerateColumns="False" CssClass="table table-striped">
            <Columns>
                <asp:BoundField DataField="PhotoId" HeaderText="ID" />
                <asp:BoundField DataField="FileName" HeaderText="File Name" />
                <asp:BoundField DataField="UploadedAt" HeaderText="Uploaded At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
            </Columns>
        </asp:GridView>
    </div>

    <script>
        const fileInput = document.getElementById('<%= fuPhoto.ClientID %>');
        const previewContainer = document.getElementById('previewContainer');

        fileInput.addEventListener('change', function () {
            previewContainer.innerHTML = ''; // Clear previous previews
            const files = fileInput.files;
            if (files.length === 0) return;

            for (let i = 0; i < files.length; i++) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    const img = document.createElement('img');
                    img.src = e.target.result;
                    img.style.maxWidth = '150px';
                    img.style.marginRight = '10px';
                    img.classList.add('img-thumbnail');
                    previewContainer.appendChild(img);
                }
                reader.readAsDataURL(files[i]);
            }
        });
    </script>
</asp:Content>
