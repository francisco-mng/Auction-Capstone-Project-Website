<%@ Page Title="Add User Item" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="AddUserItem.aspx.cs" Inherits="WebApplication1.AssistantFolder.AddUserItem" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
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

    <div class="container">

        <h2>Assistant – Add User Item</h2>
        <hr />

        <!-- SEARCH USER -->
        <div class="input-group mb-3">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                placeholder="Enter Username or Email"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search"
                CssClass="btn btn-primary" OnClick="btnSearch_Click" />
        </div>

        <asp:Label ID="lblSearchMessage" runat="server" CssClass="text-danger"></asp:Label>
        <hr />

        <!-- USER DETAILS PANEL -->
        <asp:Panel ID="pnlUserDetails" runat="server" Visible="false">

            <h4>User Information</h4>
            <asp:Label ID="lblUserDetails" runat="server" CssClass="fw-bold"></asp:Label>

            <hr />

            <!-- BANK INFO -->
            <h4>Bank Account</h4>
            <asp:Label ID="lblBankInfo" runat="server"></asp:Label>
            <br />
            <asp:Button ID="btnEditBank" runat="server" Text="Add / Edit Bank Account"
                CssClass="btn btn-warning mt-2 mb-4" OnClick="btnEditBank_Click" />

            <!-- BANK MODAL -->
            <div id="bankModal" class="modal-overlay">
                <div class="modal-box">
                    <h4>Bank Account Details</h4>
                    <hr />

                    <asp:DropDownList ID="ddlBank" runat="server" CssClass="form-select"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlBank_SelectedIndexChanged"></asp:DropDownList>

                    <br />

                    <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-select"></asp:DropDownList>

                    <br />

                    <asp:TextBox ID="txtAccountNumber" runat="server" CssClass="form-control"
                        placeholder="Account Number"></asp:TextBox>

                    <br />

                    <asp:Button ID="btnSaveBank" runat="server" CssClass="btn btn-success"
                        Text="Save" OnClick="btnSaveBank_Click" />
                    <button type="button" class="btn btn-secondary" onclick="closeBankModal()">Close</button>
                </div>
            </div>

            <hr />

            <!-- USER ITEM LISTINGS -->
            <h4>User Item Listings</h4>
            <asp:GridView ID="gvUserItems" runat="server" CssClass="table table-bordered"
                AutoGenerateColumns="true"></asp:GridView>

            <hr />

            <!-- ADD NEW ITEM -->
            <h4>Add New Item For User</h4>

            <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control mb-2"
                placeholder="Item Name"></asp:TextBox>

            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"
                Rows="3" CssClass="form-control mb-2" placeholder="Description"></asp:TextBox>

            <asp:DropDownList ID="ddlCondition" runat="server" CssClass="form-select mb-2">
                <asp:ListItem Text="New" />
                <asp:ListItem Text="Used" />
                <asp:ListItem Text="Refurbished" />
            </asp:DropDownList>

            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control mb-2"
                placeholder="Starting Price"></asp:TextBox>

            <asp:Button ID="btnAddItem" runat="server" Text="Add Item" CssClass="btn btn-primary"
                OnClick="btnAddItem_Click" />
        </asp:Panel>

    </div>

</asp:Content>
