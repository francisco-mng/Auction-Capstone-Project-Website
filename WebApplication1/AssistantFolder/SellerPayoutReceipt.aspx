<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SellerPayoutReceipt.aspx.cs" Inherits="WebApplication1.AssistantFolder.SellerPayoutReceipt" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Invoice Receipt</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" class="container mt-4">
        <h2>Invoice Receipt</h2>
        <hr />
        <p>Invoice #: <asp:Label ID="lblInvoiceNumber" runat="server" /></p>
        <p>Seller: <asp:Label ID="lblName" runat="server" /></p>
        <p>Item: <asp:Label ID="lblItem" runat="server" /></p>
        <p>Sale Amount: <asp:Label ID="lblSale" runat="server" /></p>
        <p>Commission: <asp:Label ID="lblCommission" runat="server" /></p>
        <p>Net Amount: <asp:Label ID="lblNet" runat="server" /></p>
        <p>Date: <asp:Label ID="lblDate" runat="server" /></p>
        <asp:Button ID="btnPrint" runat="server" Text="Print Receipt" CssClass="btn btn-primary mt-3"
                    OnClientClick="window.print(); return false;" />
    </form>
</body>
</html>
