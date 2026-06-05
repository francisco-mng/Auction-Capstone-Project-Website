<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="WebApplication1.UserFolder.Notifications" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>My Notifications</h2>
        
        <div class="row mb-4">
            <div class="col-md-6">
                <asp:DropDownList ID="ddlFilter" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged">
                    <asp:ListItem Text="All Notifications" Value="All"></asp:ListItem>
                    <asp:ListItem Text="Unread Only" Value="Unread"></asp:ListItem>
                    <asp:ListItem Text="Document Notifications" Value="Document"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-6 text-end">
                <asp:Button ID="btnMarkAllRead" runat="server" Text="Mark All as Read" 
                    CssClass="btn btn-primary" OnClick="btnMarkAllRead_Click" />
            </div>
        </div>

        <asp:GridView ID="gvNotifications" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered"
            EmptyDataText="No notifications found." OnRowCommand="gvNotifications_RowCommand">
            <Columns>
                <asp:BoundField DataField="Message" HeaderText="Message" />
                <asp:BoundField DataField="TimeCreated" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                <asp:TemplateField HeaderText="Read">
                    <ItemTemplate>
                        <%# GetReadStatus(Eval("IsRead")) %>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnMarkRead" runat="server" Text="Mark as Read" CommandName="MarkRead" 
                            CommandArgument='<%# Eval("NotificationID") %>' CssClass="btn btn-sm btn-success"
                            Visible='<%# !IsNotificationRead(Eval("IsRead")) %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblNoNotifications" runat="server" Text="No notifications found." 
            CssClass="alert alert-info mt-3 text-center" Visible="false"></asp:Label>
    </div>
</asp:Content>