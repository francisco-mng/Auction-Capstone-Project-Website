<%@ Page Title="My Items" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="MyItems.aspx.cs" Inherits="WebApplication1.UserFolder.MyItems" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        /* Simple modal styling */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
            z-index: 9999;
        }

        .modal-box {
            background: white;
            width: 450px;
            padding: 20px;
            margin: 120px auto;
            border-radius: 6px;
        }
    </style>

    <script>
        function openBankModal() {
            document.getElementById("bankModal").style.display = "block";
        }
        function closeBankModal() {
            document.getElementById("bankModal").style.display = "none";
        }
    </script>

    <div class="container mt-4">
        <h2>List a New Item</h2>

        <asp:Button ID="btnBankInfo" runat="server" Text="Add / Edit Bank Account"
            CssClass="btn btn-warning mb-3" OnClick="btnBankInfo_Click" />

        <!-- BANK MODAL -->
        <div id="bankModal" class="modal-overlay">
            <div class="modal-box">
                <h4>Bank Account Details</h4>
                <hr />

                <div class="mb-3">
                    <label>Bank</label>
                    <asp:DropDownList ID="ddlBank" runat="server" CssClass="form-select"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlBank_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label>Branch</label>
                    <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label>Account Number</label>
                    <asp:TextBox ID="txtAccountNumber" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <asp:Button ID="btnSaveBank" runat="server" CssClass="btn btn-success"
                    Text="Save" OnClick="btnSaveBank_Click" />
                <button type="button" class="btn btn-secondary" onclick="closeBankModal()">Close</button>
            </div>
        </div>
        <!-- END MODAL -->

        <hr />

        <div class="mb-3">
            <label>Item Name</label>
            <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label>Description</label>
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control"
                TextMode="MultiLine" Rows="3"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label>Condition</label>
            <asp:DropDownList ID="ddlCondition" runat="server" CssClass="form-select">
                <asp:ListItem Text="New" Value="New" />
                <asp:ListItem Text="Used" Value="Used" />
                <asp:ListItem Text="Refurbished" Value="Refurbished" />
            </asp:DropDownList>
        </div>

        <div class="mb-3">
            <label>Starting Price</label>
            <asp:TextBox ID="txtStartingPrice" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label>Signature</label>
            <asp:TextBox ID="txtSignature" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-check mb-3">
            <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" />
            <label class="form-check-label">I accept the terms and conditions</label>
        </div>

        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary"
            Text="Add Item" OnClick="btnSubmit_Click" />

        <hr class="my-4" />

        <h2>My Items</h2>
        <asp:GridView ID="gvMyItems" runat="server" AutoGenerateColumns="False"
            CssClass="table table-striped table-bordered">
            <Columns>
                <asp:BoundField DataField="ItemId" HeaderText="Item ID" />
                <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="Condition" HeaderText="Condition" />
                <asp:BoundField DataField="StartingPrice" HeaderText="Starting Price"
                    DataFormatString="{0:C}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:BoundField DataField="ListedAt" HeaderText="Listed At"
                    DataFormatString="{0:yyyy-MM-dd}" />
            </Columns>
        </asp:GridView>
    </div>

</asp:Content>
