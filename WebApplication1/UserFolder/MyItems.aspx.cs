using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace WebApplication1.UserFolder
{
    public partial class MyItems : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserItems();
                LoadBanks();
                LoadUserBankInfo();
            }
        }

        //---------------------------------------------------
        // BANK MODAL FUNCTIONS
        //---------------------------------------------------

        protected void btnBankInfo_Click(object sender, EventArgs e)
        {
            // Show modal
            ScriptManager.RegisterStartupScript(this, GetType(),
                "ShowModal", "openBankModal();", true);

            LoadBanks();
            LoadUserBankInfo();
        }

        private void LoadBanks()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT BankId, BankName FROM Banks ORDER BY BankName ASC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlBank.DataSource = dt;
                    ddlBank.DataValueField = "BankId";
                    ddlBank.DataTextField = "BankName";
                    ddlBank.DataBind();

                    ddlBank.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Bank --", "0"));
                }
            }
        }

        protected void ddlBank_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadBranches();

            // keep modal open
            ScriptManager.RegisterStartupScript(this, GetType(),
                "KeepModal", "openBankModal();", true);
        }

        private void LoadBranches()
        {
            ddlBranch.Items.Clear();

            if (ddlBank.SelectedValue == "0") return;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT BranchId, BranchName + ' (' + BranchCode + ')' AS FullName FROM BankBranches WHERE BankId=@BankId";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@BankId", ddlBank.SelectedValue);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        ddlBranch.DataSource = dt;
                        ddlBranch.DataValueField = "BranchId";
                        ddlBranch.DataTextField = "FullName";
                        ddlBranch.DataBind();

                        ddlBranch.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Branch --", "0"));
                    }
                }
            }
        }

        private void LoadUserBankInfo()
        {
            if (Session["UserId"] == null) return;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                string sql = "SELECT BankId, BranchId, AccountNumber FROM UserBankInfo WHERE UserId=@UserId";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                    con.Open();
                    using (SqlDataReader rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            ddlBank.SelectedValue = rdr["BankId"].ToString();
                            LoadBranches();
                            ddlBranch.SelectedValue = rdr["BranchId"].ToString();
                            txtAccountNumber.Text = rdr["AccountNumber"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnSaveBank_Click(object sender, EventArgs e)
        {
            if (ddlBank.SelectedValue == "0" ||
                ddlBranch.SelectedValue == "0" ||
                string.IsNullOrWhiteSpace(txtAccountNumber.Text))
            {
                ScriptManager.RegisterStartupScript(this, GetType(),
                    "KeepModal", "alert('Please fill all bank fields.'); openBankModal();", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                // Check if exists
                string checkSql = "SELECT COUNT(*) FROM UserBankInfo WHERE UserId=@UserId";

                using (SqlCommand checkCmd = new SqlCommand(checkSql, con))
                {
                    checkCmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                    con.Open();

                    int exists = (int)checkCmd.ExecuteScalar();
                    con.Close();

                    string sql;

                    if (exists > 0)
                    {
                        sql = @"UPDATE UserBankInfo 
                                SET BankId=@BankId, BranchId=@BranchId, AccountNumber=@Acc
                                WHERE UserId=@UserId";
                    }
                    else
                    {
                        sql = @"INSERT INTO UserBankInfo (UserId, BankId, BranchId, AccountNumber, CreatedAt)
                                VALUES (@UserId, @BankId, @BranchId, @Acc, GETDATE())";
                    }

                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                        cmd.Parameters.AddWithValue("@BankId", ddlBank.SelectedValue);
                        cmd.Parameters.AddWithValue("@BranchId", ddlBranch.SelectedValue);
                        cmd.Parameters.AddWithValue("@Acc", txtAccountNumber.Text.Trim());

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }

            ScriptManager.RegisterStartupScript(this, GetType(),
                "Saved", "alert('Bank details saved successfully!');", true);
        }

        //---------------------------------------------------
        // ITEM LISTING FUNCTIONS
        //---------------------------------------------------

        private void LoadUserItems()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT ItemId, ItemName, Description, Condition, StartingPrice, Status, ListedAt FROM WebsiteItemListings WHERE UserID=@UserId ORDER BY ListedAt DESC",
                con))
            {
                cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvMyItems.DataSource = dt;
                    gvMyItems.DataBind();
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // unchanged item insert logic
        }
    }
}
