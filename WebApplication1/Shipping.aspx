<%@ Page Title="Shipping Information" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Shipping.aspx.cs" Inherits="WebApplication1.Shipping" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Shipping Information</h2>
        <p>
            We make use of Fastway couriers. We can send parcels up to 30 cubic kg at a fixed rate, depending on area.
        </p>
        <p>
            Each lot will stipulate whether it can be couriered by us or not.
        </p>
        <p>
            When stated "cannot be couriered" this means we cannot send it via fastway couriers.
        </p>
        <p>
            Should you arrange your own courier for these items, this will be at own risk as it is normally big items or fragile items.
        </p>
        <p>
            We try our very best to pack all parcels as neatly and safely as possible but should any damages occur in transit Auction TradeHouse will not be liable for the damages.
        </p>
        <p>
            Feel free to contact us for a quote on your parcel.
        </p>
        <p>
            You are also welcome to arrange your own courier to collect from us.
        </p>
        <p>
            Auction TradeHouse can not be held liable for any damages caused by any courier company.
        </p>

        <asp:Button ID="btnBack" runat="server" CssClass="btn btn-primary mt-3" Text="Back to Home" OnClick="btnBack_Click" />
    </div>
</asp:Content>
