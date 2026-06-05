<%@ Page Title="Privacy Policy" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Privacy.aspx.cs" Inherits="WebApplication1.Privacy" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <div class="d-flex justify-content-between align-items-center">
                    <h4 class="mb-0">Privacy Policy for Auction TradeHouse</h4>
                    <asp:Button ID="btnBack" runat="server" CssClass="btn btn-light btn-sm" Text="← Back" OnClick="btnBack_Click" />
                </div>
            </div>
            <div class="card-body">
                <p>At Auction TradeHouse, accessible from <a href="https://www.deals4africaonline.co.za" target="_blank">www.auctionTradeHouse.co.za</a>, one of our main priorities is the privacy of our visitors. This Privacy Policy document contains types of information that is collected and recorded by Auction TradeHouse and how we use it.</p>

                <p>If you have additional questions or require more information about our Privacy Policy, do not hesitate to contact us.</p>

                <h5 class="mt-4" style="color: #2a5298;">Log Files</h5>
                <p>Auction TradeHouse follows a standard procedure of using log files. These files log visitors when they visit websites. All hosting companies do this and it is part of hosting services' analytics. The information collected by log files includes IP addresses, browser type, Internet Service Provider (ISP), date/time stamp, referring/exit pages, and possibly the number of clicks. These are not linked to any personally identifiable information. This is used for analyzing trends, administering the site, tracking user movement, and gathering demographic data.</p>

                <h5 class="mt-4" style="color: #2a5298;">Cookies and Web Beacons</h5>
                <p>Like any other website, Auction TradeHouse uses cookies. These cookies store information such as visitor preferences and the pages visited. This information helps us enhance user experience by tailoring content based on browser type or other visitor data.</p>

                <h5 class="mt-4" style="color: #2a5298;">Personal Information Storage</h5>
                <p>All information submitted during registration is securely stored both digitally and physically. This ensures the integrity and authenticity of our auctions. To request removal of your personal data, please contact us directly.</p>
                <p><strong>No information collected on this site is ever shared with third parties.</strong></p>

                <h5 class="mt-4" style="color: #2a5298;">Privacy Policies</h5>
                <p>This Privacy Policy was created using the help of a Privacy Policy Generator.</p>

                <h5 class="mt-4" style="color: #2a5298;">Children's Information</h5>
                <p>We place high priority on protecting children online. Parents and guardians are encouraged to monitor their children's online activity.</p>
                <p>Auction TradeHouse does not knowingly collect personal identifiable information from children under 18. If such information is accidentally collected, contact us and we will remove it promptly.</p>

                <h5 class="mt-4" style="color: #2a5298;">Online Privacy Policy Only</h5>
                <p>This Privacy Policy applies only to information collected through our website. It does not apply to offline information or other channels.</p>

                <h5 class="mt-4" style="color: #2a5298;">Consent</h5>
                <p>By using our website, you consent to this Privacy Policy and agree to the Terms and Conditions.</p>
            </div>
        </div>
    </div>

    <style>
        .card-body p {
            line-height: 1.6;
            margin-bottom: 1rem;
        }
        
        .card-body h5 {
            font-weight: 600;
            margin-bottom: 1rem;
        }
        
        .card-body a {
            color: #2a5298;
            text-decoration: none;
        }
        
        .card-body a:hover {
            text-decoration: underline;
        }
        
        .card-body strong {
            color: #2a5298;
        }
    </style>
</asp:Content>