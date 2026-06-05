<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebApplication1.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>About Auction TradeHouse</h2>
        <p class="mt-3">
            Auction TradeHouse was established in 2016 and started out as a small bargain hunting platform.
            Due to the increasing demand of our products, Auction TradeHouse today consists of live and online auctions 
            (<strong>Live auctions currently on hold</strong>) as well as a retail outlet at Wonderboom Junction shopping center in Pretoria.
        </p>
        <p>
            For easy accessibility, we developed the online auction and have an online retail store in progress.
            We pride ourselves in honest and reliable business ethics, and customer service is one of our highest priorities.
        </p>

        <asp:Button ID="btnBack" runat="server" CssClass="btn btn-primary mt-3" Text="Back to Home" OnClick="btnBack_Click" />
    </div>
</asp:Content>
