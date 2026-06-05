<%@ Page Title="Invoice Receipt" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Receipt.aspx.cs" Inherits="WebApplication1.AssistantFolder.Receipt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Invoices</h2>

        <div class="mb-3">
            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select w-auto d-inline-block">
                <asp:ListItem Text="All" Value="" />
                <asp:ListItem Text="Awaiting Payment" Value="Awaiting Payment" />
                <asp:ListItem Text="Paid" Value="Paid" />
            </asp:DropDownList>
            <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-primary ms-2" OnClick="btnFilter_Click" />
        </div>

        <asp:UpdatePanel ID="upInvoices" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:GridView ID="gvInvoices" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                    <Columns>
                        <asp:BoundField DataField="InvoiceID" HeaderText="Invoice ID" />
                        <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice Number" />
                        <asp:BoundField DataField="Name" HeaderText="Buyer Name" />
                        <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                        <asp:BoundField DataField="SaleAmount" HeaderText="Sale Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="Commission" HeaderText="Commission" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="NetAmount" HeaderText="Net Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="InvoiceDate" HeaderText="Invoice Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                        <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />

                        <!-- View Receipt Column -->
                        <asp:TemplateField HeaderText="Receipt">
                            <ItemTemplate>
                                <asp:HyperLink ID="hlViewReceipt" runat="server"
                                    NavigateUrl='<%# "InvoiceReceipt.aspx?InvoiceID=" + Eval("InvoiceID") %>'
                                    Text="View Receipt" CssClass="btn btn-info btn-sm"
                                    Target="_blank"></asp:HyperLink>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>