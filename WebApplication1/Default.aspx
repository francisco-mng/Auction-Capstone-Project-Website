<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication1._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">
        <div class="row align-items-center">

            <!-- Left: Auction Image -->
            <div class="col-md-6 mb-4 mb-md-0">
                <img src="Images/HomePagePicture.jpg" alt="Auction Banner" class="img-fluid rounded shadow" style="max-width: 100%; height: auto;" />
            </div>

            <!-- Right: Info Box -->
            <div class="col-md-6">
                <div style="background-color: #add8e6; padding: 30px; border-radius: 10px;">
                    <h4 class="text-white mb-3">JOIN OUR WEEKLY ONLINE AUCTION</h4>

                    <h1 class="fw-bold text-white" style="font-size: 3rem;">BARGAIN HUNTER?</h1>

                    <h1 class="fw-bold text-black" style="font-size: 3rem; margin-top: -10px;">THIS IS FOR YOU</h1>

                    <p class="text-white mt-4" style="font-size: 1.1rem;">
                        Get great deals every week on tools, gadgets, toys, automotive accessories and much, much, much more.
                        Sign up for FREE and start bidding.
                    </p>

                    <a href="Auction.aspx" class="btn btn-primary btn-lg mt-3">BID NOW</a>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
