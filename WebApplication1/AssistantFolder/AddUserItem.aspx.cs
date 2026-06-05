using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.AssistantFolder
{
    public partial class AddUserItem : System.Web.UI.Page
    {
        int SelectedUserId
        {
            get { return ViewState["SelectedUserId"] != null ? (int)ViewState["SelectedUserId"] : 0; }
            set { ViewState["SelectedUserId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlUserDetails.Visible = false;
            }
        }

        //---------------------------------------
        // SEARCH USER
        //---------------------------------------
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            lblSearchMessage.Text = "";
            pnlUserDetails.Visible = false;

            string search = txtSearch.Text.Trim();
            if (search == "")
            {
                lblSearchMessage.Text = "Please enter a username or email.";
                return;
            }

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT UserId, Name, Email FROM UserRegistration WHERE Name=@s OR Email=@s", con))
            {
                cmd.Parameters.AddWithValue("@s", search);
                con.Open();

                using (SqlDataReader rdr = cmd.ExecuteReader())
                {
                    if (!rdr.Read())
                    {
                        lblSearchMessage.Text = "User not found. Please register the customer first.";
                        return;
                    }

                    SelectedUserId = Convert.ToInt32(rdr["UserId"]);
                    lblUserDetails.Text = $"Name: {rdr["Name"]} <br /> Email: {rdr["Email"]}";
                }
            }

            pnlUserDetails.Visible = true;
            LoadBankInfo();
            LoadUserItems();
            LoadBanks();
        }

        //---------------------------------------
        // LOAD BANK INFO
        //---------------------------------------
        private void LoadBankInfo()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT B.BankName, BB.BranchName, U.AccountNumber
                  FROM UserBankInfo U
                  INNER JOIN Banks B ON U.BankId = B.BankId
                  INNER JOIN BankBranches BB ON U.BranchId = BB.BranchId
                  WHERE U.UserId=@UserId", con))
            {
                cmd.Parameters.AddWithValue("@UserId", SelectedUserId);
                con.Open();

                using (SqlDataReader rdr = cmd.ExecuteReader())
                {
                    if (!rdr.Read())
                    {
                        lblBankInfo.Text = "<span class='text-danger'>No bank account added.</span>";
                        return;
                    }

                    lblBankInfo.Text =
                        $"Bank: {rdr["BankName"]}<br/>" +
                        $"Branch: {rdr["BranchName"]}<br/>" +
                        $"Account: {rdr["AccountNumber"]}";
                }
            }
        }

        //---------------------------------------
        // BANK MODAL
        //---------------------------------------
        protected void btnEditBank_Click(object sender, EventArgs e)
        {
            LoadBanks();
            LoadUserBankIntoForm();

            ScriptManager.RegisterStartupScript(this, GetType(),
                "ShowModal", "openBankModal();", true);
        }

        private void LoadBanks()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlDataAdapter da = new SqlDataAdapter("SELECT BankId, BankName FROM Banks ORDER BY BankName", con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlBank.DataSource = dt;
                ddlBank.DataValueField = "BankId";
                ddlBank.DataTextField = "BankName";
                ddlBank.DataBind();

                ddlBank.Items.Insert(0, "-- Select Bank --");
            }
        }

        protected void ddlBank_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadBranches();
            ScriptManager.RegisterStartupScript(this, GetType(), "KeepOpen", "openBankModal();", true);
        }

        private void LoadBranches()
        {
            ddlBranch.Items.Clear();

            if (ddlBank.SelectedIndex == 0) return;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT BranchId, BranchName + ' (' + BranchCode + ')' AS FullName FROM BankBranches WHERE BankId=@B", con))
            {
                cmd.Parameters.AddWithValue("@B", ddlBank.SelectedValue);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlBranch.DataSource = dt;
                    ddlBranch.DataValueField = "BranchId";
                    ddlBranch.DataTextField = "FullName";
                    ddlBranch.DataBind();
                }
            }

            ddlBranch.Items.Insert(0, "-- Select Branch --");
        }

        private void LoadUserBankIntoForm()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT BankId, BranchId, AccountNumber FROM UserBankInfo WHERE UserId=@U", con))
            {
                cmd.Parameters.AddWithValue("@U", SelectedUserId);
                con.Open();

                using (SqlDataReader rdr = cmd.ExecuteReader())
                {
                    if (!rdr.Read()) return;

                    ddlBank.SelectedValue = rdr["BankId"].ToString();
                    LoadBranches();
                    ddlBranch.SelectedValue = rdr["BranchId"].ToString();
                    txtAccountNumber.Text = rdr["AccountNumber"].ToString();
                }
            }
        }

        protected void btnSaveBank_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string check = "SELECT COUNT(*) FROM UserBankInfo WHERE UserId=@U";
                SqlCommand checkCmd = new SqlCommand(check, con);
                checkCmd.Parameters.AddWithValue("@U", SelectedUserId);

                con.Open();
                int exists = (int)checkCmd.ExecuteScalar();
                con.Close();

                string sql = exists > 0
                    ? "UPDATE UserBankInfo SET BankId=@B, BranchId=@BR, AccountNumber=@A WHERE UserId=@U"
                    : "INSERT INTO UserBankInfo (UserId, BankId, BranchId, AccountNumber, CreatedAt) VALUES (@U, @B, @BR, @A, GETDATE())";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@U", SelectedUserId);
                    cmd.Parameters.AddWithValue("@B", ddlBank.SelectedValue);
                    cmd.Parameters.AddWithValue("@BR", ddlBranch.SelectedValue);
                    cmd.Parameters.AddWithValue("@A", txtAccountNumber.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            LoadBankInfo();

            ScriptManager.RegisterStartupScript(this, GetType(),
                "Close", "closeBankModal(); alert('Bank info saved!');", true);
        }

        //---------------------------------------
        // LOAD USER ITEMS
        //---------------------------------------
        private void LoadUserItems()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT ItemId, ItemName, Description, Condition, StartingPrice, Status FROM WebsiteItemListings WHERE UserID=@U", con))
            {
                cmd.Parameters.AddWithValue("@U", SelectedUserId);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvUserItems.DataSource = dt;
                    gvUserItems.DataBind();
                }
            }
        }

        //---------------------------------------
        // ADD NEW ITEM FOR USER
        //---------------------------------------
        protected void btnAddItem_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"INSERT INTO WebsiteItemListings (UserID, ItemName, Description, Condition, StartingPrice, Status, ListedAt)
                  VALUES (@U, @N, @D, @C, @P, 'Pending', GETDATE())", con))
            {
                cmd.Parameters.AddWithValue("@U", SelectedUserId);
                cmd.Parameters.AddWithValue("@N", txtItemName.Text);
                cmd.Parameters.AddWithValue("@D", txtDescription.Text);
                cmd.Parameters.AddWithValue("@C", ddlCondition.SelectedValue);
                cmd.Parameters.AddWithValue("@P", txtPrice.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadUserItems();

            ScriptManager.RegisterStartupScript(this, GetType(),
                "OK", "alert('Item added successfully!');", true);
        }
    }
}
