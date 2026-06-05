<%@ Page Title="Seller Payout Receipt" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="PrintReceipt.aspx.cs"
    Inherits="WebApplication1.Assistant.PrintReceipt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5" id="printArea">
        <h2 class="text-center">Seller Payout Receipt</h2>
        <hr />

        <asp:Label ID="lblReceipt" runat="server"></asp:Label>

        <div class="mt-4 text-center">
            <asp:Button ID="btnPrintPage" runat="server" Text="Print" CssClass="btn btn-primary"
                OnClientClick="window.print(); return false;" />
        </div>
    </div>
</asp:Content>
