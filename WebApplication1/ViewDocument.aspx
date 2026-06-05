<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDocument.aspx.cs" Inherits="WebApplication1.ViewDocument" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>View Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4>Document Viewer</h4>
                <button type="button" onclick="window.close()" class="btn btn-secondary">Close Window</button>
            </div>
            
            <!-- PDF Viewer -->
            <div id="pdfViewer" runat="server" visible="false">
                <iframe id="pdfFrame" runat="server" width="100%" height="600px" style="border:1px solid #ddd;"></iframe>
            </div>
            
            <!-- Image Viewer -->
            <div id="imageViewer" runat="server" visible="false" class="text-center">
                <asp:Image ID="imgDocument" runat="server" style="max-width:100%; max-height:600px;" />
            </div>

            <!-- Download Link -->
            <div class="text-center mt-3">
                <asp:HyperLink ID="hlDownload" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Download Document" />
            </div>

            <!-- Error Message -->
            <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger mt-3" Visible="false" />
        </div>
    </form>
</body>
</html>