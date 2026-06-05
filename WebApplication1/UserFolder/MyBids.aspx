<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyBids.aspx.cs" Inherits="WebApplication1.MyBids" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>My Bids</h2>

        <!-- Status Label -->
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger mb-3" Text=""></asp:Label>

        <!-- UpdatePanel for Ajax Refresh -->
        <asp:UpdatePanel ID="upMyBids" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:GridView ID="gvMyBids" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                    <Columns>
                        <asp:BoundField DataField="ItemId" HeaderText="Item ID" />
                        <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                        <asp:BoundField DataField="YourBid" HeaderText="Your Bid" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="CurrentHighestBid" HeaderText="Current Highest Bid" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="EndDate" HeaderText="Ends At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                        <asp:BoundField DataField="BidStatus" HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
