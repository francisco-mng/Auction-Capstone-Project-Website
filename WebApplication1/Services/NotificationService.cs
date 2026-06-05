using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class NotificationService
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["AuctionDB"].ConnectionString;

        public void CreateNotification(Notification notification)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"INSERT INTO Notification 
                                (UserID, UserType, NotificationType, RelatedItemType, ItemID, AuctionID, Message, isRead, TimeCreated)
                                VALUES 
                                (@UserID, @UserType, @NotificationType, @RelatedItemType, @ItemID, @AuctionID, @Message, @isRead, @TimeCreated)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", notification.UserID);
                cmd.Parameters.AddWithValue("@UserType", notification.UserType);
                cmd.Parameters.AddWithValue("@NotificationType", notification.NotificationType);
                cmd.Parameters.AddWithValue("@RelatedItemType", notification.RelatedItemType ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@ItemID", notification.ItemID ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@AuctionID", notification.AuctionID ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@Message", notification.Message);
                cmd.Parameters.AddWithValue("@isRead", notification.IsRead);
                cmd.Parameters.AddWithValue("@TimeCreated", notification.TimeCreated);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public List<Notification> GetUnreadNotifications(int userId)
        {
            var notifications = new List<Notification>();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT NotificationID, UserID, UserType, NotificationType, 
                                        RelatedItemType, ItemID, AuctionID, Message, isRead, TimeCreated
                                FROM Notification 
                                WHERE UserID = @UserID AND isRead = 0
                                ORDER BY TimeCreated DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        notifications.Add(new Notification
                        {
                            NotificationID = (int)reader["NotificationID"],
                            UserID = (int)reader["UserID"],
                            UserType = reader["UserType"].ToString(),
                            NotificationType = reader["NotificationType"].ToString(),
                            RelatedItemType = reader["RelatedItemType"] as string,
                            ItemID = reader["ItemID"] as int?,
                            AuctionID = reader["AuctionID"] as int?,
                            Message = reader["Message"].ToString(),
                            IsRead = (bool)reader["isRead"],
                            TimeCreated = (DateTime)reader["TimeCreated"]
                        });
                    }
                }
            }
            return notifications;
        }

        public int GetUnreadCount(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT COUNT(*) 
                                FROM Notification 
                                WHERE UserID = @UserID 
                                AND (isRead = 0 OR isRead IS NULL)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                return (int)cmd.ExecuteScalar();
            }
        }

        public void MarkAsRead(int notificationId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE Notification SET isRead = 1 WHERE NotificationID = @NotificationID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@NotificationID", notificationId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void MarkAllAsRead(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Notification 
                                SET isRead = 1 
                                WHERE UserID = @UserID 
                                AND (isRead = 0 OR isRead IS NULL)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}