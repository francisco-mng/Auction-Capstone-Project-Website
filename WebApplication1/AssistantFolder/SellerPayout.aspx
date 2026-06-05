<%@ Page Title="Seller Payout Management" MasterPageFile="~/Site.Master"
    Language="C#" AutoEventWireup="true"
    CodeBehind="SellerPayout.aspx.cs"
    Inherits="WebApplication1.Assistant.SellerPayout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Seller Payout Lookup</h2>

    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" Placeholder="Enter seller email or name"></asp:TextBox>
    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary mt-2" OnClick="btnSearch_Click" />

    <asp:GridView ID="gvSellerPayout" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered mt-3">
        <Columns>
            <asp:BoundField DataField="SellerName" HeaderText="Seller" />
            <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
            <asp:BoundField DataField="ItemName" HeaderText="Item" />
            <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
            <asp:BoundField DataField="Status" HeaderText="Status" />

            <asp:TemplateField HeaderText="Receipt">
                <ItemTemplate>
                    <asp:Button ID="btnPrint" runat="server" Text="Print Receipt"
                        CommandArgument='<%# Eval("PayoutID") %>'
                        CssClass="btn btn-secondary"
                        OnClick="btnPrint_Click" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
