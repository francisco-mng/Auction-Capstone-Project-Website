<%@ Page Title="Live Auction" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Auction.aspx.cs" Inherits="WebApplication1.Auction" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManagerProxy ID="ScriptManagerProxy1" runat="server" />

    <div class="container mt-4">
        <h2 class="mb-4">Live Auction</h2>

        <asp:UpdatePanel ID="upAuctionItems" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <asp:Repeater ID="rptAuctionItems" runat="server" OnItemDataBound="rptAuctionItems_ItemDataBound">
                        <ItemTemplate>
                            <div class="col-md-4 mb-4">
                                <!-- Card wrapper for graying out -->
                                <div class="card shadow-sm h-100" id="cardDiv" runat="server">
                                    <!-- Carousel for item photos -->
                                    <div class="carousel slide" id="carousel<%# Eval("ItemID") %>" data-bs-ride="carousel">
                                        <div class="carousel-inner">
                                            <%# RenderPhotos(Eval("ItemID")) %>
                                        </div>
                                        <button class="carousel-control-prev" type="button" data-bs-target="#carousel<%# Eval("ItemID") %>" data-bs-slide="prev">
                                            <span class="carousel-control-prev-icon"></span>
                                        </button>
                                        <button class="carousel-control-next" type="button" data-bs-target="#carousel<%# Eval("ItemID") %>" data-bs-slide="next">
                                            <span class="carousel-control-next-icon"></span>
                                        </button>
                                    </div>

                                    <div class="card-body">
                                        <h5 class="card-title">Lot #<%# Eval("ItemID") %>: <%# Eval("ItemName") %></h5>
                                        <p class="text-muted small"><%# Eval("Description") %></p>
                                        <p><strong>Starting Price:</strong> <%# Eval("StartingPrice", "{0:C}") %></p>
                                        <p><strong>Current Bid:</strong> <%# Eval("FinalPrice") == DBNull.Value ? "No bids yet" : string.Format("{0:C}", Eval("FinalPrice")) %></p>
                                        <p><strong>Starts:</strong> <%# FormatStartDate(Eval("ApprovedAt")) %></p>
                                        <p><strong>Ends:</strong> <%# FormatEndDate(Eval("EndDate"), Eval("ApprovedAt")) %></p>

                                        <!-- Bid input -->
                                        <asp:Panel ID="pnlBid" runat="server" CssClass="mb-2">
                                            <asp:TextBox ID="txtBid" runat="server" CssClass="form-control mb-2" placeholder="Enter your bid"></asp:TextBox>
                                            <asp:Label ID="lblBidError" runat="server" CssClass="text-danger"></asp:Label>
                                        </asp:Panel>

                                        <asp:Button ID="btnBid" runat="server" Text="Place Bid" CssClass="btn btn-primary w-100 mt-2" CommandArgument='<%# Eval("ItemID") %>' OnClick="btnBid_Click" />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:AsyncPostBackTrigger ControlID="Timer1" EventName="Tick" />
            </Triggers>
        </asp:UpdatePanel>

        <asp:Timer ID="Timer1" runat="server" Interval="15000" OnTick="Timer1_Tick" />
    </div>

    <!-- Image Modal -->
    <div class="modal fade" id="imageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-dialog-centered modal-xl">
            <div class="modal-content bg-transparent border-0">
                <div class="modal-body text-center position-relative">
                    <button type="button" class="btn-close position-absolute top-0 end-0 m-3 bg-white rounded-circle p-3" data-bs-dismiss="modal" aria-label="Close"></button>
                    <img id="modalImage"  src ="" class="img-fluid rounded shadow-lg" alt="Full view" style="max-height:80vh;" />
                    <button class="btn btn-light position-absolute top-50 start-0 translate-middle-y" onclick="prevImage(event)">❮</button>
                    <button class="btn btn-light position-absolute top-50 end-0 translate-middle-y" onclick="nextImage(event)">❯</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        let currentImageIndex = 0;
        let currentImageList = [];

        function showFullImage(imageUrl, allImages) {
            currentImageList = allImages.split('|');
            currentImageIndex = currentImageList.indexOf(imageUrl);
            document.getElementById('modalImage').src = imageUrl;
            new bootstrap.Modal(document.getElementById('imageModal')).show();
        }

        function nextImage(event) {
            if (event) event.stopPropagation();
            if (currentImageList.length === 0) return;
            currentImageIndex = (currentImageIndex + 1) % currentImageList.length;
            document.getElementById('modalImage').src = currentImageList[currentImageIndex];
        }

        function prevImage(event) {
            if (event) event.stopPropagation();
            if (currentImageList.length === 0) return;
            currentImageIndex = (currentImageIndex - 1 + currentImageList.length) % currentImageList.length;
            document.getElementById('modalImage').src = currentImageList[currentImageIndex];
        }
    </script>
</asp:Content>
