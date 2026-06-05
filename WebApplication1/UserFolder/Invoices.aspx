<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Invoices.aspx.cs" Inherits="WebApplication1.UserFolder.Invoices" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>My Invoices</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger mb-3"></asp:Label>

        <asp:UpdatePanel ID="upMyInvoices" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:GridView ID="gvInvoices" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                    <Columns>
                        <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
                        <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                        <asp:BoundField DataField="SaleAmount" HeaderText="Sale Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="Commission" HeaderText="Commission" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="NetAmount" HeaderText="Net Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="InvoiceDate" HeaderText="Invoice Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                        <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />
                    </Columns>
                </asp:GridView>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
