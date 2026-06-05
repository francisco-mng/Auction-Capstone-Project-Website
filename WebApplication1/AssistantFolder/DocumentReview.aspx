<%@ Page Title="Document Review" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DocumentReview.aspx.cs" Inherits="WebApplication1.AssistantFolder.DocumentReview" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>User Registration Document Review</h2>
        
        <div class="row mb-3">
            <div class="col-md-4">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name or email..."></asp:TextBox>
            </div>
            <div class="col-md-3">
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                    <asp:ListItem Text="All Documents" Value=""></asp:ListItem>
                    <asp:ListItem Text="Pending Review" Value="Pending"></asp:ListItem>
                    <asp:ListItem Text="Approved" Value="Approved"></asp:ListItem>
                    <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
            </div>
        </div>

        <asp:GridView ID="gvDocuments" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered"
            OnRowCommand="gvDocuments_RowCommand" DataKeyNames="UserID" OnRowDataBound="gvDocuments_RowDataBound"
            EmptyDataText="No documents found for review.">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="User ID" />
                <asp:BoundField DataField="Name" HeaderText="First Name" />
                <asp:BoundField DataField="Surname" HeaderText="Last Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="IDNumber" HeaderText="ID Number" />
                <asp:BoundField DataField="RegistrationDate" HeaderText="Registered" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="DocumentStatus" HeaderText="Status" />
                <asp:BoundField DataField="ReviewDate" HeaderText="Last Review" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="ReviewedBy" HeaderText="Reviewed By" />
                
                <asp:TemplateField HeaderText="Document">
                    <ItemTemplate>
                        <asp:HyperLink ID="hlViewDocument" runat="server" 
                            NavigateUrl='<%# Eval("IDDocument", "~/ViewDocument.aspx?file={0}") %>'
                            Text="View Document" Target="_blank" CssClass="btn btn-sm btn-info" />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="ApproveDoc" 
                            CommandArgument='<%# Eval("UserID") %>' CssClass="btn btn-sm btn-success me-1"
                            Visible='<%# Eval("DocumentStatus").ToString() != "Approved" %>' 
                            OnClientClick="return confirm('Are you sure you want to approve this document?');" />
                            
                        <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="RejectDoc" 
                            CommandArgument='<%# Eval("UserID") %>' CssClass="btn btn-sm btn-danger"
                            Visible='<%# Eval("DocumentStatus").ToString() != "Rejected" %>' 
                            OnClientClick='<%# "return getRejectionReason(" + Eval("UserID") + ");" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-info mt-3" Visible="false"></asp:Label>
        
        <!-- Hidden fields for rejection -->
        <asp:HiddenField ID="hdnRejectionReason" runat="server" />
        <asp:HiddenField ID="hdnRejectUserId" runat="server" />
    </div>

    <script type="text/javascript">
        function getRejectionReason(userId) {
            var reason = prompt('Please enter the rejection reason for user ID ' + userId + ':');
            if (reason !== null && reason.trim() !== '') {
                // Store the reason in hidden fields and trigger postback
                document.getElementById('<%= hdnRejectionReason.ClientID %>').value = reason;
                document.getElementById('<%= hdnRejectUserId.ClientID %>').value = userId;
                __doPostBack('RejectDocument', '');
                return false;
            }
            return false; // Cancel the action
        }
    </script>
</asp:Content>