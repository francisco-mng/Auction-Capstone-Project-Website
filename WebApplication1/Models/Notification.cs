using System;

namespace WebApplication1.Models
{
    public class Notification
    {
        public int NotificationID { get; set; }
        public int UserID { get; set; }
        public string UserType { get; set; }
        public string NotificationType { get; set; }
        public string RelatedItemType { get; set; }
        public int? ItemID { get; set; }
        public int? AuctionID { get; set; }
        public string Message { get; set; }
        public bool IsRead { get; set; }
        public DateTime TimeCreated { get; set; }
    }
}