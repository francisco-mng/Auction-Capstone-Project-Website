<%@ Page Title="Payment Approval" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="PaymentApproval.aspx.cs"
    Inherits="WebApplication1.ManagerFolder.PaymentApproval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Seller Payout Approvals</h2>

    <asp:Label ID="lblStatus" runat="server" CssClass="text-success mb-3"></asp:Label>

    <asp:GridView ID="gvPayouts" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
        <Columns>
            <asp:BoundField DataField="PayoutID" HeaderText="Payout ID" />
            <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
            <asp:BoundField DataField="SellerName" HeaderText="Seller" />
            <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
            <asp:BoundField DataField="Status" HeaderText="Status" />
            <asp:BoundField DataField="RequestedAt" HeaderText="Requested At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
            <asp:BoundField DataField="ApprovedAt" HeaderText="Approved At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button ID="btnApprove" runat="server" Text="Approve" CssClass="btn btn-success"
                        CommandArgument='<%# Eval("PayoutID") %>'
                        OnClick="btnApprove_Click"
                        Enabled='<%# Eval("Status").ToString() == "Pending" %>' />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>
