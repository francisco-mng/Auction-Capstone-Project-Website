<%@ Page Title="Frequently Asked Questions" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FAQ.aspx.cs" Inherits="WebApplication1.FAQ" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h2>Frequently Asked Questions</h2>

        <h5 class="mt-4">Q: Why should I upload my ID document?</h5>
        <p>
            A: By law everyone attending an auction, whether live or online, should submit FICA documents including a valid copy of your ID.
            (Also refer to our Privacy Policy)
        </p>

        <h5>Q: I am struggling to upload my ID document?</h5>
        <p>
            A: The main reason for this is that the system only allows file sizes of 2MB or less. Please try to reduce the file size and try again.
        </p>

        <h5>Q: I have registered but cannot bid (Account on hold)</h5>
        <p>
            A: Without uploading a valid ID document, you will not be given bidding access. Also, any outstanding invoices can result in a hold.
            Please contact administrators before making payment as goods may have already been resold.
        </p>

        <h5>Q: What does "bidder access pending" mean?</h5>
        <p>
            A: After registration, your account will stay in "Pending Status" until an admin approves it.
            This might take time depending on the day and workload.
        </p>

        <h5>Q: Why do certain lots end later than the specified time?</h5>
        <p>
            A: If a bid is placed in the last 2 minutes, the system auto-extends the lot by 3 minutes to allow a fair chance to counter-bid.
            This feature is known as "sniper protection".
        </p>

        <h5>Q: What is auto bidding?</h5>
        <p>
            A: Auto bidding is a system feature that bids on your behalf up to your maximum amount.
        </p>

        <h5>Q: How do I set my auto bid?</h5>
        <p>
            A: Click the gear icon under the lot time, enter your max bid (considering 10% commission), and place your bid.
        </p>

        <h5>Q: How does auto bidding work?</h5>
        <p>
            A: The system places bids on your behalf in increments until your max is reached or you win. 
            If two users enter the same max bid, the earliest bidder gets preference.
        </p>

        <h5>Q: Who is bidding against me?</h5>
        <p>
            A: Click the small hand icon on the lot to view the bidding history.
        </p>

        <h5>Q: Why does the site seem slow to load?</h5>
        <p>
            A: Try reducing the "lots per page" setting to improve performance — especially useful for slow internet connections.
        </p>

        <h5>Q: What is "My Watchlist"?</h5>
        <p>
            A: When you bid on an item, it’s added to your Watchlist so you can track it easily. 
            Removing it from the Watchlist doesn’t remove your bid.
        </p>

        <h5>Q: Where do I find my invoice?</h5>
        <p>
            A: Invoices are generated automatically about 15 minutes after the auction ends.
            Find it under Menu > Auction > Bidder Invoices. It will also be emailed to you.
        </p>
        <asp:Button ID="btnBack" runat="server" CssClass="btn btn-primary mt-4" Text="Back to Home" OnClick="btnBack_Click" />
    </div>
    </asp:Content>
