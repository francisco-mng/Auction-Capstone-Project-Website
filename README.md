# Auction Management Capstone Website

A comprehensive ASP.NET WebForms application designed to facilitate online auctions. This platform allows users (Bidders and Sellers) to list items, place bids, and manage transactions, while providing staff members (Assistants and Managers) with tools to oversee the process, manage inventory, verify documents, approve payouts, and generate reports.

## Features

- **Real-Time Bidding Interface:** Auction listings with image carousels and simulated real-time bidding updates.
- **Role-Based Access Control:** Distinct workspaces for Users, Assistants, Managers, and System Administrators.
- **User Lifecycle Management:** Multi-step registration, password hashing, and bank account linking.
- **Staff Operations:** Inventory management, document verification, and payout processing.
- **Integrated Support:** Built-in notification system and chat widget.

## Prerequisites & Development Environment

### IDE Requirement: Visual Studio (Full)
This project is an **ASP.NET WebForms (.NET Framework 4.7.2)** application. 

**You must use the full [Microsoft Visual Studio IDE](https://visualstudio.microsoft.com/) (e.g., Community, Professional, or Enterprise 2019/2022).** 
- Visual Studio Code (VS Code) is **not recommended** for this project because it lacks the built-in drag-and-drop designer, ASP.NET WebForms tooling, and IIS Express integration required to easily develop, build, and run this application.
- When installing Visual Studio, ensure you select the **"ASP.NET and web development"** workload.

### Database
- **Microsoft SQL Server** (e.g., SQL Server Express, Developer edition, or a remote server).

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/francisco-mng/Auction-Capstone-Project-Website.git
```

### 2. Open the Project
1. Open Visual Studio.
2. Select **File > Open > Project/Solution**.
3. Navigate to the cloned repository and open the `WebApplication1.sln` file.

### 3. Database Configuration (Crucial Step)

By default, the project is configured to connect to a specific remote database. **You must update the connection string to point to your own SQL Server instance.**

1. In Visual Studio's Solution Explorer, locate and open the `WebApplication1/Web.config` file.
2. Find the `<connectionStrings>` section near the top of the file:

```xml
<connectionStrings>
    <add name="AuctionDB"
         connectionString="Data Source=146.230.177.46;Initial Catalog=WstGrp9;User ID=WstGrp9;Password=YOUR_PASSWORD_HERE"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

3. Update the `connectionString` attribute to match your local or remote SQL Server credentials. For example, a local SQL Express connection string might look like this:

```xml
<connectionStrings>
    <add name="AuctionDB"
         connectionString="Data Source=localhost\SQLEXPRESS;Initial Catalog=YourDatabaseName;Integrated Security=True"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

*(Note: Ensure your database schema is properly set up. You may need to run provided SQL scripts if available, or recreate the tables manually based on the application's Data Access logic).*

### 4. Email Configuration (Optional but Recommended)

The application uses an SMTP server for email notifications (e.g., registration verification). 

1. Open `WebApplication1/Web.config`.
2. Locate the `<mailSettings>` section.
3. Replace the `from`, `userName`, and `password` values with your own SMTP credentials (e.g., an App Password if using Gmail).

### 5. Run the Application
1. Set `WebApplication1` as the Startup Project (right-click the project in Solution Explorer -> Set as Startup Project).
2. Press **F5** or click the **Start** button at the top of Visual Studio to build the project and launch it in your default browser via IIS Express.
