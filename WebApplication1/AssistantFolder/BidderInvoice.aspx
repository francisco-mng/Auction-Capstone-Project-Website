<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BidderInvoice.aspx.cs" Inherits="WebApplication1.AssistantFolder.BidderInvoice" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="container mt-4">
        <h2>Bidder Invoices</h2>

        <!-- Select a user -->
        <asp:DropDownList ID="ddlUsers" runat="server" CssClass="form-select mb-3" AutoPostBack="true" OnSelectedIndexChanged="ddlUsers_SelectedIndexChanged">
        </asp:DropDownList>

        <asp:Label ID="lblStatus" runat="server" CssClass="text-success mb-3"></asp:Label>

        <asp:GridView ID="gvBidderInvoices" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
            <Columns>
                <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice #" />
                <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                <asp:BoundField DataField="SaleAmount" HeaderText="Sale Amount" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Commission" HeaderText="Commission" DataFormatString="{0:C}" />
                <asp:BoundField DataField="NetAmount" HeaderText="Net Amount" DataFormatString="{0:C}" />
                <asp:BoundField DataField="InvoiceDate" HeaderText="Invoice Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnMarkPaid" runat="server" Text="Mark as Paid" CssClass="btn btn-success"
                            CommandArgument='<%# Eval("InvoiceID") %>' OnClick="btnMarkPaid_Click"
                            Enabled='<%# Eval("PaymentStatus").ToString() == "Awaiting Payment" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
