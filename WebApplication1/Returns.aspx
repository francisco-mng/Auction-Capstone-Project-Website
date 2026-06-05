<%@ Page Title="Returns & Exchanges" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Returns.aspx.cs" Inherits="WebApplication1.Returns" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Returns & Exchanges</h2>
        <p>
            Items can be viewed on our premises Saturday 08h00 - 14h00.
        </p>
        <p>
            We will also give as much information on a product, as possible, please make sure to read the description.
        </p>
        <p>
            The information given on a lot is what we have available. We do not have additional photos, model numbers etc. If you are not sure, rather bid on the side of caution.
        </p>
        <p>
            As stated in our T&Cs all goods are sold "voetstoots", however goods sold as working or new can be tested upon collection within 5 working days after the conclusion of the auction.
        </p>
        <p>
            Should the item for whatever reason be collected after the stipulated time, this option will expire as the seller will be paid out within 7 working days for his goods.
        </p>
        <p>
            Should the item not be working, the transaction is voidable. This is only applicable to items sold as working or new.
        </p>
        <p>
            Once goods has left our premises the buyer has accepted the terms of the sale and condition of the product, and goods will not be refundable for whatsoever reason.
        </p>
        <p>
            Goods sold on auction is sold without any guarantee or warranty.
        </p>

        <asp:Button ID="btnBack" runat="server" CssClass="btn btn-primary mt-3" Text="Back to Home" OnClick="btnBack_Click" />
    </div>
</asp:Content>
