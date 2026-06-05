<%@ Page Title="Terms and Conditions" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Terms.aspx.cs" Inherits="WebApplication1.Terms" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <div class="d-flex justify-content-between align-items-center">
                    <h4 class="mb-0">Terms and Conditions of Sale</h4>
                    <asp:Button ID="btnBack" runat="server" CssClass="btn btn-light btn-sm" Text="← Back" OnClick="btnBack_Click" />
                </div>
            </div>
            <div class="card-body">
                <p>The bidder must register to participate in the auction. Any bid made without proper registration will be invalid.</p>
                <p>Auction TradeHouse reserves the right to refuse participation without the necessity of furnishing any reasons.</p>
                <p>All bids will attract a 10% buyer's commission fee plus 15% VAT on the commission.</p>
                <p>Every bid constitutes an offer to purchase (by clicking the bid button or any other form of bidding).</p>
                <p>The highest bidder accepted by the auctioneer shall be the purchaser, unless RESERVE or SUBJECT TO CONFIRMATION is applicable.</p>

                <p><strong>All sales are conducted as one of the following:</strong></p>
                <ul>
                    <li><strong>NO RESERVE</strong> – No minimum price. The item sells to the highest bidder.</li>
                    <li><strong>RESERVE</strong> – A minimum price must be met. If not, the item may be withdrawn.</li>
                    <li><strong>SUBJECT TO CONFIRMATION</strong> – The seller has 2 business days to accept/reject the offer.</li>
                </ul>

                <p>All items are sold "voetstoots" (as is), with no guarantees or warranties by Deals 4 Africa or the seller.</p>
                <p>Goods may be viewed Saturdays from 08h00 to 14h00 – see FAQ and Returns Policy.</p>

                <p>The auctioneer has full discretion to control, regulate, accept, or reject bids. Their decision is final in disputes.</p>
                <p>Collusion between buyers ("ringing") is strictly prohibited and may result in suspension or termination of bidding rights.</p>

                <p>The auctioneer can correct errors in the auction process. If not correctable, the sale is void and no party has claims.</p>
                <p>A sale is final once the auctioneer announces it (e.g. fall of the hammer).</p>

                <p>Auction TradeHouse uses "sniper protection" – bidding is extended if last-minute bids occur.</p>
                <p>We strive for 24/7 system uptime but are not liable for outages due to maintenance, load, or signal issues.</p>

                <p><strong>Risk Transfer:</strong> Risk passes to the purchaser at the close of bidding on each lot.</p>

                <p><strong>Payment Terms:</strong></p>
                <ul>
                    <li><strong>LIVE AUCTION:</strong> Pay during or immediately after via cash, card, or instant EFT.</li>
                    <li><strong>ONLINE AUCTION:</strong> Pay within 48 hours via EFT, card, or cash.</li>
                </ul>

                <p>Collection must occur within 14 days. After that, storage charges of R30/day apply. After 30 days, uncollected items may be resold.</p>
                <p>By registering, the purchaser agrees to these terms whether present at the auction or not.</p>
            </div>
        </div>
    </div>

    <style>
        .card-body p {
            line-height: 1.6;
            margin-bottom: 1rem;
        }
        
        .card-body ul {
            margin-bottom: 1rem;
            padding-left: 1.5rem;
        }
        
        .card-body li {
            margin-bottom: 0.5rem;
        }
        
        .card-body strong {
            color: #2a5298;
        }
    </style>
</asp:Content>