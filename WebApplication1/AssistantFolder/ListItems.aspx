<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListItems.aspx.cs" Inherits="WebApplication1.AssistantFolder.ListItems" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="mb-3">Item Listings Management</h2>
        <p>Update item statuses, upload photos, and approve items for auction.</p>

        <asp:GridView ID="gvItems" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered"
            OnRowCommand="gvItems_RowCommand">
            <Columns>
                <asp:BoundField DataField="ItemId" HeaderText="Item ID" ReadOnly="True" />
                <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                <asp:BoundField DataField="UserId" HeaderText="User ID" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:BoundField DataField="ListedAt" HeaderText="Listed At" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="StartingPrice" HeaderText="Starting Price" DataFormatString="{0:C}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnMarkArrived" runat="server" Text="Mark Arrived" CommandName="MarkArrived" CommandArgument='<%# Eval("ItemId") %>' CssClass="btn btn-sm btn-primary me-1"
                            Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                        <asp:Button ID="btnUploadPhotos" runat="server" Text="Upload Photos" CommandName="UploadPhotos" CommandArgument='<%# Eval("ItemId") %>' CssClass="btn btn-sm btn-warning me-1"
                            Visible='<%# Eval("Status").ToString() == "Waiting for Photos" %>' />
                        <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="Approve" CommandArgument='<%# Eval("ItemId") %>' CssClass="btn btn-sm btn-success"
                            Visible='<%# Eval("Status").ToString() == "Waiting for Photos" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
