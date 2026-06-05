<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="WebApplication1.Notifications" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Notifications</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2>My Notifications</h2>
            
            <!-- Simple test message -->
            <div class="alert alert-success">
                <h4>✅ NOTIFICATIONS PAGE IS WORKING!</h4>
                <p>If you can see this, the page loads correctly.</p>
            </div>

            <asp:Label ID="lblTest" runat="server" CssClass="alert alert-info"></asp:Label>

            <div class="mt-3">
                <a href="Default.aspx" class="btn btn-primary">Back to Home</a>
            </div>
        </div>
    </form>
</body>
</html>