using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace WebApplication1.Helper
{
    public class InvoiceManager
    {
        public static int GenerateInvoices()
        {
            int rowsAffected = 0;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString))
            {
                con.Open();

                string sql = @"
                    INSERT INTO InvoiceWebsite (InvoiceNumber, Name, ItemName, SaleAmount, Commission, NetAmount, InvoiceDate, PaymentStatus)
                    SELECT 
                        CONCAT('INV-', FORMAT(GETDATE(), 'yyyyMMddHHmmss'), '-', i.ItemId) AS InvoiceNumber,
                        u.Name AS Name,
                        i.ItemName,
                        b.Amount AS SaleAmount,
                        (b.Amount * 0.10) AS Commission,
                        (b.Amount - (b.Amount * 0.10)) AS NetAmount,
                        GETDATE() AS InvoiceDate,
                        'Awaiting Payment' AS PaymentStatus
                    FROM WebsiteItemListings i
                    INNER JOIN WebsiteBids b ON i.WinnerId = b.BidderId AND i.ItemId = b.ItemId
                    INNER JOIN UserRegistration u ON i.WinnerId = u.UserId
                    WHERE i.EndDate < GETDATE()
                    AND i.WinnerId IS NOT NULL
                    AND NOT EXISTS (
                        SELECT 1 FROM InvoiceWebsite inv 
                        WHERE inv.ItemName = i.ItemName
                    )";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    rowsAffected = cmd.ExecuteNonQuery();
                }
            }

            return rowsAffected;
        }
    }
}