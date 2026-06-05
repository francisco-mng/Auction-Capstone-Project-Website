using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;


namespace WebApplication1.UserFolder
{
    /// <summary>
    /// Summary description for BankApi
    /// </summary>
    public class BankApi : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json";
            string action = context.Request.QueryString["action"] ?? context.Request.Form["action"];

            try
            {
                switch ((action ?? "").ToLowerInvariant())
                {
                    case "getbanks":
                        WriteJson(context, GetBanks());
                        break;
                    case "getbranches":
                        int bankId = int.TryParse(context.Request.QueryString["bankId"], out var bId) ? bId : 0;
                        WriteJson(context, GetBranches(bankId));
                        break;
                    case "getuserbank":
                        WriteJson(context, GetUserBank(context));
                        break;
                    case "saveuserbank":
                        SaveUserBank(context);
                        break;
                    default:
                        WriteJson(context, new { success = false, message = "Invalid action." });
                        break;
                }
            }
            catch (Exception ex)
            {
                WriteJson(context, new { success = false, message = ex.Message });
            }
        }

        private void WriteJson(HttpContext context, object obj)
        {
            var js = new JavaScriptSerializer();
            context.Response.Write(js.Serialize(obj));
        }

        private List<object> GetBanks()
        {
            var list = new List<object>();
            string cs = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand("SELECT BankId, BankName FROM Banks ORDER BY BankName", con))
            {
                con.Open();
                using (var rdr = cmd.ExecuteReader())
                {
                    while (rdr.Read())
                    {
                        list.Add(new { bankId = (int)rdr["BankId"], bankName = rdr["BankName"].ToString() });
                    }
                }
            }
            return list;
        }

        private List<object> GetBranches(int bankId)
        {
            var list = new List<object>();
            string cs = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand("SELECT BranchId, BranchName, BranchCode FROM BankBranches WHERE BankId=@BankId ORDER BY BranchName", con))
            {
                cmd.Parameters.AddWithValue("@BankId", bankId);
                con.Open();
                using (var rdr = cmd.ExecuteReader())
                {
                    while (rdr.Read())
                    {
                        list.Add(new { branchId = (int)rdr["BranchId"], branchName = rdr["BranchName"].ToString(), branchCode = rdr["BranchCode"].ToString() });
                    }
                }
            }
            return list;
        }

        private object GetUserBank(HttpContext context)
        {
            if (context.Session["UserId"] == null) return new { success = false, message = "Not authenticated" };

            int userId = Convert.ToInt32(context.Session["UserId"]);
            string cs = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand(@"
            SELECT ub.BankInfoId, ub.UserID, ub.BankId, ub.BranchId, ub.AccountNumber, ub.CreatedAt,
                   b.BankName, br.BranchName, br.BranchCode
            FROM UserBankInfo ub
            LEFT JOIN Banks b ON ub.BankId=b.BankId
            LEFT JOIN BankBranches br ON ub.BranchId=br.BranchId
            WHERE ub.UserID=@UserID", con))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                con.Open();
                using (var rdr = cmd.ExecuteReader())
                {
                    if (rdr.Read())
                    {
                        return new
                        {
                            success = true,
                            data = new
                            {
                                bankInfoId = rdr["BankInfoId"] != DBNull.Value ? Convert.ToInt32(rdr["BankInfoId"]) : 0,
                                bankId = rdr["BankId"] != DBNull.Value ? Convert.ToInt32(rdr["BankId"]) : 0,
                                branchId = rdr["BranchId"] != DBNull.Value ? Convert.ToInt32(rdr["BranchId"]) : 0,
                                accountNumber = rdr["AccountNumber"] != DBNull.Value ? rdr["AccountNumber"].ToString() : "",
                                bankName = rdr["BankName"] != DBNull.Value ? rdr["BankName"].ToString() : "",
                                branchName = rdr["BranchName"] != DBNull.Value ? rdr["BranchName"].ToString() : "",
                                branchCode = rdr["BranchCode"] != DBNull.Value ? rdr["BranchCode"].ToString() : ""
                            }
                        };
                    }
                }
            }
            return new { success = true, data = (object)null };
        }

        private void SaveUserBank(HttpContext context)
        {
            if (context.Session["UserId"] == null)
            {
                WriteJson(context, new { success = false, message = "Not authenticated" });
                return;
            }

            int userId = Convert.ToInt32(context.Session["UserId"]);
            int bankId = int.TryParse(context.Request.Form["bankId"], out var b) ? b : 0;
            int branchId = int.TryParse(context.Request.Form["branchId"], out var br) ? br : 0;
            string accountNumber = (context.Request.Form["accountNumber"] ?? "").Trim();
            int bankInfoId = int.TryParse(context.Request.Form["bankInfoId"], out var bi) ? bi : 0;

            if (bankId == 0 || branchId == 0 || string.IsNullOrEmpty(accountNumber))
            {
                WriteJson(context, new { success = false, message = "Bank, branch and account number are required." });
                return;
            }

            string cs = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

            using (var con = new SqlConnection(cs))
            {
                con.Open();
                if (bankInfoId > 0)
                {
                    using (var cmd = new SqlCommand(@"UPDATE UserBankInfo
                                                 SET BankId=@BankId, BranchId=@BranchId, AccountNumber=@AccountNumber
                                                 WHERE BankInfoId=@BankInfoId AND UserID=@UserID", con))
                    {
                        cmd.Parameters.AddWithValue("@BankId", bankId);
                        cmd.Parameters.AddWithValue("@BranchId", branchId);
                        cmd.Parameters.AddWithValue("@AccountNumber", accountNumber);
                        cmd.Parameters.AddWithValue("@BankInfoId", bankInfoId);
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        int rows = cmd.ExecuteNonQuery();
                        WriteJson(context, new { success = rows > 0, message = rows > 0 ? "Updated" : "Update failed" });
                        return;
                    }
                }
                else
                {
                    using (var cmd = new SqlCommand(@"INSERT INTO UserBankInfo (UserID,BankId,BranchId,AccountNumber,CreatedAt)
                                                 VALUES (@UserID,@BankId,@BranchId,@AccountNumber,GETDATE())", con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@BankId", bankId);
                        cmd.Parameters.AddWithValue("@BranchId", branchId);
                        cmd.Parameters.AddWithValue("@AccountNumber", accountNumber);
                        int rows = cmd.ExecuteNonQuery();
                        WriteJson(context, new { success = rows > 0, message = rows > 0 ? "Saved" : "Save failed" });
                        return;
                    }
                }
            }
        }
        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}