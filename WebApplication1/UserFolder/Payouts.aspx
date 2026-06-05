<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payouts.aspx.cs" Inherits="WebApplication1.UserFolder.Payouts" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>My Payouts</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger mb-3"></asp:Label>

        <asp:GridView ID="gvMyPayouts" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
            <Columns>
                <asp:BoundField DataField="PayoutID" HeaderText="Payout ID" />
                <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
                <asp:BoundField DataField="ItemName" HeaderText="Item" />
                <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:BoundField DataField="CreatedAt" HeaderText="Requested At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                <asp:BoundField DataField="ApprovedAt" HeaderText="Approved At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
