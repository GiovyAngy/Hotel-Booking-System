# Hotel Booking Management System

* 🇮🇹 [Versione Italiana](README_IT.md)
* 🇩🇪 [Deutsche Version](README_DE.md)

## 📁 Project Structure

```
hotel-booking-system/
│
├── resources/
│   └── database.sql          # SQL script for database creation
│
├── README_IT.md
├── README_DE.md
├── README.md                 # This file
│
└── Hotel-Booking-System.jar  # Executable application file
```

---

## 🛠️ Installation Instructions

### Prerequisites
- **Java Runtime Environment (JRE)**: Java 17 or higher
- **Database**: MySQL 8.0+ or PostgreSQL 12+
- **Administrative Access**: To configure the database

### Installation Steps

#### 1️⃣ **Database Creation**
Run the SQL script located in the `database.sql` file:

- **For MySQL:**
  ```bash
  mysql -u root -p < database.sql
  ```

- **For PostgreSQL:**
  ```bash
  psql -U postgres -f database.sql
  ```

**Note:** The script automatically creates the database and includes sample data for testing the application.

#### 2️⃣ **Running the Application**
Launch the `.jar` file:
```bash
java -jar Hotel-Booking-System.jar
```

#### 3️⃣ **Database Configuration**
On first application startup:

1. In the configuration window, enter the following data:
   - **Database Host**: (e.g., `localhost`, `127.0.0.1`)
   - **Port**: (default `3306` for MySQL, `5432` for PostgreSQL)
   - **Database Name**: `hotel_booking_system`
   - **Username**: (e.g., `root` for MySQL, `postgres` for PostgreSQL)
   - **Password**: Leave empty if no password is set

2. Click **"Connect"** to complete the configuration

---

## 📖 Application Description

The **Hotel Booking Management System** is a comprehensive desktop application designed to manage all aspects of hotel operations. Built with Java Swing, it provides an intuitive interface for managing reservations, rooms, guests, accounting, revenue management, and administrative tasks.

### Key Features:
- **Multi-user system** with role-based access control
- **Complete booking lifecycle** management (from reservation to checkout)
- **Dynamic pricing** with revenue management tools
- **Accounting module** with invoicing and payment tracking
- **Automated daily closures** at midnight
- **Multi-language support** (English, German, Italian)
- **Comprehensive reporting** with multiple export formats
- **Corporate guest management** with automatic discounts
- **Loyalty card system** with tiered benefits
- **Housekeeping management** for room status tracking

The application is designed for hotels of all sizes and supports multiple user roles including Admin, Manager, Receptionist, Accounting Staff, Revenue Manager, and Housekeeping Staff.

---

## 📊 Application Features - User Guide by Panel

### 🔐 **Login Panel**
The entry point to the application with secure authentication.

**Features:**
- ✅ Secure login with username and password
- ✅ Password encryption (BCrypt hashing)
- ✅ Language selection (English, German, Italian)
- ✅ Database configuration dialog
- ✅ Remember database settings
- ✅ Connection validation
- ✅ Error handling with user-friendly messages
- ✅ Auto-reconnect on connection loss

**How to Use:**
1. Select your preferred language from the dropdown
2. Enter your username and password
3. Click "Login"
4. If it's the first time, configure database connection via the settings button

---

### 🏠 **Dashboard Panel**
Central overview of daily hotel operations and key metrics.

**Features:**
- ✅ Real-time statistics display
- ✅ Today's check-ins list with guest names and times
- ✅ Today's check-outs list with room numbers and times
- ✅ Quick booking access (double-click to view details)
- ✅ Room status overview (Clean, Dirty, Maintenance, Out of Service)
- ✅ Number of arrivals and departures today
- ✅ Auto-refresh capability
- ✅ Current date display
- ✅ Color-coded status indicators

**How to Use:**
1. View today's check-ins in the top table
2. View today's check-outs in the bottom table
3. Double-click any booking to view full details
4. Monitor room status on the right panel
5. Dashboard automatically refreshes when bookings are modified

---

### 📅 **Booking Panel**
Complete reservation management from creation to checkout.

**Features:**
- ✅ Create new bookings with guest and room selection
- ✅ View all bookings in a sortable table
- ✅ Edit existing bookings (dates, room, guests)
- ✅ Delete bookings with confirmation
- ✅ Check-in guests (changes status to "Checked In")
- ✅ Check-out guests (changes status to "Checked Out")
- ✅ Cancel bookings (changes status to "Cancelled")
- ✅ Real-time search and filter functionality
- ✅ Booking status management (Pending, Confirmed, Checked In, Checked Out, Cancelled)
- ✅ Automatic price calculation including:
  - Base room price
  - Extra adult charges
  - Extra child charges
  - Breakfast charges
  - Corporate discounts
  - Loyalty card discounts
- ✅ Booking history tracking
- ✅ Guest information display
- ✅ Room availability validation
- ✅ Overlapping booking prevention
- ✅ Multiple guest support per booking
- ✅ Breakfast option per guest

**How to Use:**
1. Click "Add Booking" to create a new reservation
2. Select guest from dropdown or create a new guest
3. Choose room and dates
4. Select number of adults and children
5. Add breakfast options if needed
6. System automatically calculates total price
7. Save the booking
8. Use search field to find specific bookings
9. Double-click a booking to view/edit details
10. Right-click for quick actions (Check-in, Check-out, Cancel)

---

### 🛏️ **Room Panel**
Manage hotel rooms, types, and room status.

**Features:**
- ✅ View all rooms with current status
- ✅ Add new rooms with floor and number
- ✅ Edit room details (type, capacity, status)
- ✅ Delete rooms (with validation)
- ✅ Change room status (Clean, Dirty, Maintenance, Out of Service)
- ✅ Define room types (Single, Double, Suite, Family, Twin)
- ✅ Set maximum adults and children per room
- ✅ Set child age limit per room type
- ✅ Base price configuration per room type
- ✅ Room descriptions and notes
- ✅ Floor organization
- ✅ Room availability visualization
- ✅ Maintenance scheduling
- ✅ Quick status update buttons

**How to Use:**
1. View all rooms in the main table
2. Click "Add Room" to create a new room
3. Enter room number, floor, and select room type
4. Set maximum capacity (adults and children)
5. Set initial status
6. Edit rooms by selecting and clicking "Edit"
7. Change room status for housekeeping coordination
8. Filter by status or room type
9. Use "Room Types" tab to manage room categories and pricing

---

### 👥 **Guest Panel**
Complete guest profile management and history tracking.

**Features:**
- ✅ Create new guest profiles
- ✅ Edit guest information
- ✅ Delete guest records (with validation)
- ✅ Store guest contact details (email, phone)
- ✅ Save guest addresses (street, city, postal code, country)
- ✅ Loyalty card management with card number
- ✅ Loyalty card tiers (Base, Silver, Gold, Platinum, Exclusive)
- ✅ Automatic discount calculation based on loyalty level
- ✅ Corporate guest association
- ✅ Guest booking history view
- ✅ Search guests by name, email, or card number
- ✅ Export guest list to Excel/CSV
- ✅ Guest statistics (total bookings, total spent)
- ✅ VIP guest flagging

**How to Use:**
1. Click "Add Guest" to create a new profile
2. Enter guest name, surname, and contact details
3. Add address information
4. Assign loyalty card type if applicable
5. Link to company for corporate guests
6. View guest booking history by selecting guest and clicking "History"
7. Search for guests using the search field
8. Edit guest details as needed
9. System automatically applies loyalty discounts on new bookings

**Loyalty Card Benefits:**
- **Base**: 0% discount (default)
- **Silver**: 5% discount on room rates
- **Gold**: 10% discount on room rates
- **Platinum**: 15% discount on room rates
- **Exclusive**: 20% discount on room rates

---

### 🏢 **Company Panel**
Manage corporate clients and business accounts.

**Features:**
- ✅ Create company profiles
- ✅ Edit company information
- ✅ Delete companies (with validation)
- ✅ Store legal addresses
- ✅ Store billing addresses (can differ from legal)
- ✅ VAT number registration
- ✅ Company-specific VAT rate configuration
- ✅ Corporate discount rate settings
- ✅ Associate guests with companies
- ✅ View company booking history
- ✅ Company statistics and reports
- ✅ Automatic invoice generation with company details
- ✅ Bulk pricing for corporate agreements

**How to Use:**
1. Click "Add Company" to create new corporate client
2. Enter company name and tax information (VAT number)
3. Set legal address
4. Set billing address (if different)
5. Configure VAT rate (e.g., 20%, 22%)
6. Set corporate discount rate (e.g., 15% off)
7. Link guests to company
8. All bookings from company guests automatically receive corporate discount
9. Invoices include company details and VAT calculations

---

### 💰 **Accounting Panel**
Comprehensive financial management with multiple tabs.

**Main Features:**
- ✅ Multi-tab interface (Invoices, Payments, Daily Closures, Summary)
- ✅ Daily closure automation
- ✅ Manual daily closure option
- ✅ Financial summary dashboard
- ✅ Date range filtering
- ✅ Export capabilities
- ✅ Real-time balance calculations

#### **Invoices Tab:**
- ✅ View all invoices in chronological order
- ✅ Filter invoices by date range
- ✅ Invoice status management (Issued, Paid, Cancelled)
- ✅ View invoice details with line items
- ✅ Automatic invoice generation from bookings
- ✅ Invoice number auto-increment
- ✅ VAT calculation and display
- ✅ Company invoice handling
- ✅ Guest invoice handling
- ✅ Edit invoice status
- ✅ Export individual invoice to PDF
- ✅ Print invoices
- ✅ Invoice search functionality

#### **Payments Tab:**
- ✅ Record new payments
- ✅ View all payments history
- ✅ Multiple payment methods (Cash, Credit Card, Bank Transfer, Check)
- ✅ Partial payment support
- ✅ Refund processing
- ✅ Link payments to invoices
- ✅ Payment confirmation
- ✅ Payment date tracking
- ✅ Outstanding balance calculation
- ✅ Payment notes and references

#### **Daily Closures Tab:**
- ✅ View all past daily closures
- ✅ Automatic closure at midnight
- ✅ Manual closure trigger
- ✅ Daily revenue summary
- ✅ Cash and card payment breakdown
- ✅ Number of check-ins and check-outs
- ✅ Bookings summary for the day
- ✅ Outstanding invoices tracking
- ✅ Closure confirmation
- ✅ View detailed closure reports

#### **Summary Tab:**
- ✅ Total revenue display (current month)
- ✅ Total payments received
- ✅ Outstanding balance (unpaid invoices)
- ✅ Month-to-date statistics
- ✅ Year-to-date statistics
- ✅ Visual indicators (green/red for profit/loss)
- ✅ Quick financial health overview

**How to Use:**
1. **For Invoices**: 
   - Select date range to view invoices
   - Double-click to view details
   - Use "Change Status" to mark as paid
   - Export individual invoices via "Export PDF"

2. **For Payments**:
   - Click "Add Payment" to record new payment
   - Select associated invoice
   - Choose payment method
   - Enter amount (can be partial)
   - Add notes if needed
   - System updates invoice balance automatically

3. **For Daily Closure**:
   - Review automatic closures each morning
   - Click "Perform Closure" for manual closure
   - View detailed breakdown of the day's activities
   - Export closure report if needed

4. **For Summary**:
   - Monitor financial health at a glance
   - Check outstanding balances
   - Review month/year totals
   - Use for quick financial decision-making

---

### 📝 **Invoice Panel** (Standalone)
Dedicated invoice management with advanced features.

**Features:**
- ✅ Issue new invoices manually
- ✅ Automatic invoice creation from bookings
- ✅ Progressive invoice numbering
- ✅ Invoice detail lines management
- ✅ Multiple items per invoice
- ✅ Quantity and unit price control
- ✅ Automatic total calculation
- ✅ VAT calculation per line item
- ✅ Invoice header customization
- ✅ Customer information on invoice
- ✅ Company logo integration
- ✅ Invoice templates
- ✅ PDF export with professional formatting
- ✅ Email invoice capability
- ✅ Invoice archive

**How to Use:**
1. Select booking to invoice
2. System generates invoice automatically
3. Review line items (room charges, breakfasts, extras)
4. Verify VAT calculations
5. Confirm and issue invoice
6. Print or email to guest
7. View historical invoices anytime

---

### 💳 **Payment Panel** (Standalone)
Dedicated payment tracking and processing.

**Features:**
- ✅ Record single payments
- ✅ Record multiple payments for one invoice
- ✅ Split payments across payment methods
- ✅ Refund management
- ✅ Payment method tracking (Cash, Card, Transfer, Check)
- ✅ Payment confirmation receipts
- ✅ Transaction ID/reference storage
- ✅ Payment date and time recording
- ✅ Automatic balance update
- ✅ Payment history per invoice
- ✅ Payment reversal capability
- ✅ Payment notes

**How to Use:**
1. Click "Add Payment"
2. Select invoice to pay
3. Enter payment amount
4. Choose payment method
5. Add transaction reference if applicable
6. Confirm payment
7. System updates invoice status automatically
8. Print payment receipt if needed

---

### 📊 **Report Panel**
Advanced reporting and export capabilities.

**Features:**
- ✅ Multiple report types:
  - Invoice Report
  - Payment Report
  - Booking Report
  - Monthly Summary
  - Occupancy Report
  - Revenue Report
- ✅ Date range selection
- ✅ Report preview before export
- ✅ Export formats:
  - PDF (formatted documents)
  - Excel (XLSX with formulas)
  - CSV (data export)
  - JSON (API integration)
  - XML (system integration)
- ✅ Print directly from preview
- ✅ Custom report filters
- ✅ Scheduled report generation
- ✅ Report templates
- ✅ Statistics visualization
- ✅ Comparative analysis (period over period)

**How to Use:**
1. Select report type from dropdown
2. Set date range using date pickers
3. Click "Generate Preview" to view report
4. Review data in preview pane
5. Select export format
6. Click "Export" to save file
7. Choose save location
8. Open exported file with appropriate application

**Report Types Explained:**
- **Invoice Report**: All invoices for period with totals and VAT
- **Payment Report**: All payments received with method breakdown
- **Booking Report**: All bookings with status and revenue
- **Monthly Summary**: Complete financial overview for the month
- **Occupancy Report**: Room occupancy rates and availability
- **Revenue Report**: Revenue analysis by room type and date

---

### 💰 **Revenue Panel**
Dynamic pricing and revenue management tools.

**Features:**
- ✅ Monthly calendar view of prices
- ✅ Price management by room type
- ✅ Daily price customization
- ✅ Bulk price updates for date ranges
- ✅ Seasonal pricing strategies
- ✅ Weekend vs weekday pricing
- ✅ Extra person charges:
  - Extra adult pricing
  - Extra child pricing
  - Child age limit configuration
- ✅ Breakfast pricing
- ✅ Price rules creation and management
- ✅ Dynamic rate adjustments
- ✅ Occupancy-based pricing
- ✅ Price history tracking
- ✅ Revenue forecasting
- ✅ Visual price calendar

**How to Use:**
1. Select month using navigation arrows
2. Choose room type from dropdown
3. View current prices in calendar grid
4. Click on a date to edit that day's price
5. Use "Bulk Apply" to set prices for multiple days:
   - Select start date
   - Select end date
   - Enter price
   - Apply to all days in range
6. Set extra charges:
   - Extra adult price per night
   - Extra child price per night
   - Breakfast price per person
7. Review price changes in calendar
8. System automatically uses these prices for new bookings

**Pricing Strategies:**
- Set higher prices for weekends and holidays
- Lower prices for weekdays to increase occupancy
- Seasonal adjustments (summer/winter rates)
- Special event pricing
- Early bird discounts
- Last-minute deals

---

### 🧹 **Housekeeper Panel**
Room status management and cleaning coordination.

**Features:**
- ✅ Real-time room status overview
- ✅ Room cleaning log
- ✅ Change room status:
  - Clean → Ready for guest
  - Dirty → Needs cleaning
  - Maintenance → Under repair
  - Stay → Guest currently in room
  - Departure → Checkout day
  - Out of Service → Room unavailable
- ✅ Priority cleaning list
- ✅ Cleaning task assignment
- ✅ Cleaning completion tracking
- ✅ Time tracking for cleaning tasks
- ✅ Housekeeper performance metrics
- ✅ Room inspection notes
- ✅ Maintenance request creation
- ✅ Floor-by-floor view
- ✅ Quick status update buttons

**How to Use:**
1. View all rooms with current status
2. See priority list (departures first, then dirty rooms)
3. Select a room to update
4. Click status button to change:
   - "Mark Clean" when cleaning complete
   - "Mark Dirty" if needs cleaning
   - "Maintenance" if repair needed
5. Add notes about room condition
6. View cleaning history
7. Track time spent on each room
8. Generate cleaning reports

**Room Status Workflow:**
- Guest checks out → Status: Departure
- Housekeeper cleans → Status: Dirty → Clean
- Room ready for new guest → Status: Clean
- Guest checks in → Status: Stay
- Guest checks out → Cycle repeats

---

### ⚙️ **Admin Panel**
System administration and configuration.

**Features:**

#### **User Management Tab:**
- ✅ Create new user accounts
- ✅ Edit user details
- ✅ Delete users (with validation)
- ✅ Password management (BCrypt encrypted)
- ✅ Role assignment:
  - ADMIN (full access)
  - MANAGER (operations access)
  - RECEPTIONIST (booking & guest access)
  - ACCOUNTING (financial access)
  - REVENUE (pricing access)
  - HOUSEKEEPER (room status access)
- ✅ User activation/deactivation
- ✅ User activity logs
- ✅ Last login tracking
- ✅ Password reset functionality

#### **Room Types Tab:**
- ✅ Define room categories
- ✅ Set base prices per room type
- ✅ Room type descriptions
- ✅ Capacity configuration
- ✅ Amenities list per type
- ✅ Room type icons/images
- ✅ Active/inactive room types

#### **Price Rules Tab:**
- ✅ Create pricing rules
- ✅ Rule priority management
- ✅ Date-based rules
- ✅ Occupancy-based rules
- ✅ Seasonal rules
- ✅ Special event rules
- ✅ Minimum stay rules
- ✅ Maximum stay rules

#### **External Services Tab:**
- ✅ Configure OTA integrations:
  - Booking.com
  - Expedia
  - Airbnb
  - Other platforms
- ✅ API key management
- ✅ API endpoint configuration
- ✅ Token storage (encrypted)
- ✅ Service status monitoring
- ✅ Sync settings
- ✅ Commission tracking

#### **Hotel Settings Tab:**
- ✅ Hotel name configuration
- ✅ Hotel address
- ✅ Contact information
- ✅ Tax/VAT settings
- ✅ Default currency
- ✅ Business hours
- ✅ Check-in/check-out times
- ✅ Cancellation policies
- ✅ Deposit requirements
- ✅ Bank details for invoices:
  - Bank name
  - IBAN
  - BIC/SWIFT
- ✅ Logo upload
- ✅ Email templates
- ✅ System preferences

**How to Use:**

1. **User Management**:
   - Click "Add User" to create account
   - Enter username and initial password
   - Assign appropriate role
   - User can change password on first login
   - Deactivate users instead of deleting for audit trail

2. **Room Types**:
   - Define all room categories your hotel offers
   - Set base prices (can be overridden in Revenue panel)
   - Describe amenities and features
   - Used throughout system for room categorization

3. **Price Rules**:
   - Create rules for automatic pricing
   - Rules apply automatically based on conditions
   - Higher priority rules override lower priority
   - Useful for complex pricing strategies

4. **External Services**:
   - Add API credentials for each OTA
   - Test connection to ensure proper setup
   - Monitor sync status
   - Track commissions per platform

5. **Hotel Settings**:
   - Complete all fields for professional invoices
   - Set system-wide defaults
   - Upload logo for branding
   - Configure business rules

---

## 🌐 Multi-Language Support

The application supports three languages with complete interface translation:

- 🇬🇧 **English** - Full interface translation
- 🇩🇪 **German (Deutsch)** - Complete German interface
- 🇮🇹 **Italian (Italiano)** - Full Italian interface

**Features:**
- ✅ Language selection at login
- ✅ All menus translated
- ✅ All dialogs translated
- ✅ All messages translated
- ✅ Date format localization
- ✅ Currency format localization
- ✅ Number format localization

---

## 🔒 Security Features

- ✅ Password encryption using BCrypt
- ✅ Role-based access control (RBAC)
- ✅ Session management
- ✅ Audit trail for critical operations
- ✅ Database connection encryption
- ✅ Input validation to prevent SQL injection
- ✅ Secure API key storage
- ✅ User activity logging
- ✅ Automatic session timeout
- ✅ Password strength requirements

---

## 📋 System Requirements

### Minimum Requirements
- **Memory (RAM)**: 2 GB
- **Disk Space**: 200 MB
- **Screen Resolution**: 1024x768 (recommended 1366x768 or higher)
- **Internet Connection**: For external service synchronization (optional)
- **Operating System**: Windows 7+, macOS 10.12+, Linux (with Java support)

### Recommended Requirements
- **Memory (RAM)**: 4 GB or higher
- **Disk Space**: 500 MB
- **Screen Resolution**: 1920x1080
- **Internet Connection**: Broadband for cloud backups
- **Operating System**: Windows 10+, macOS 12+, Ubuntu 20.04+

---

## 👥 User Roles and Permissions

### **ADMIN**
Full system access, including:
- All panels and features
- User management
- System configuration
- Database management
- Security settings

### **MANAGER**
Operational management access:
- Dashboard
- Bookings (create, edit, check-in, check-out)
- Rooms (view, edit, status)
- Guests (full management)
- Companies (full management)
- Accounting (view, create invoices/payments)
- Revenue (full pricing control)
- Reports (all reports)

### **RECEPTIONIST**
Front desk operations:
- Dashboard
- Bookings (create, edit, check-in, check-out)
- Guests (create, edit, view)
- Companies (view, link guests)
- Basic reports

### **ACCOUNTING**
Financial operations:
- Dashboard (view only)
- Accounting (full access)
- Invoices (full management)
- Payments (full management)
- Reports (financial reports)
- Daily closures

### **REVENUE**
Pricing management:
- Dashboard (view only)
- Bookings (view only)
- Revenue (full pricing control)
- Price rules
- Reports (revenue reports)

### **HOUSEKEEPER**
Room management:
- Housekeeper panel (full access)
- Room status updates
- Cleaning logs
- Maintenance requests

---

## 🔒 Default Login Credentials

After running the SQL script, you can log in with:
- **Username**: `admin`
- **Password**: `admin123`


 or
- **Username**: `manager`
- **Password**: `manager1`

⚠️ **IMPORTANT**: Change the password immediately after first login for security reasons!

**To Change Password:**
1. Log in as admin
2. Go to Admin Panel
3. Select Users tab
4. Edit your user account
5. Enter new password
6. Save changes

---

## ❓ Frequently Asked Questions

**Q: The database won't connect?**
A: Check that MySQL/PostgreSQL service is running and credentials are correct. Verify the database name is `hotel_booking_system`.

**Q: Which Java version should I use?**
A: Java 17 or higher (Java 21 recommended for best performance).

**Q: Where are files stored?**
A: All data is stored in the configured database. No local files except configuration.

**Q: Can I modify the default data?**
A: Yes, through the Admin panel after login. You can add/edit/delete all master data.

**Q: How do I create a backup?**
A: Use your database's native backup tools (mysqldump for MySQL, pg_dump for PostgreSQL).

**Q: Can multiple users access simultaneously?**
A: Yes, the system supports concurrent users accessing the same database.

**Q: How do I add new room types?**
A: Admin Panel → Room Types tab → Add Room Type

**Q: What if I forget the admin password?**
A: Connect directly to the database and update the user table, or run the database script again (will reset all data).

**Q: Can I customize invoice templates?**
A: Currently, invoice format is standard. Customization requires code modification.

**Q: How are prices calculated?**
A: Base room price + (extra adults × adult rate) + (extra children × child rate) + (breakfast count × breakfast rate) - discounts (loyalty + corporate)

**Q: What happens at midnight?**
A: Automatic daily closure runs, calculating the day's financial summary.

**Q: Can I export reports?**
A: Yes, to PDF, Excel, CSV, JSON, and XML formats via the Report Panel.

---

## 🛠️ Technical Support

### Common Issues and Solutions

**Issue: Application won't start**
- Solution: Verify Java is installed: `java -version`
- Ensure you're running Java 17+

**Issue: Database connection error**
- Solution: Check database service is running
- Verify credentials in configuration
- Test database connection manually

**Issue: Slow performance**
- Solution: Check database indexes
- Increase JVM memory: `java -Xmx2G -jar Hotel-Booking-System.jar`
- Review database size and cleanup old data

**Issue: Login fails**
- Solution: Verify username and password
- Check user is active in database
- Reset password via database if needed

**Issue: Prices not calculating correctly**
- Solution: Check revenue panel settings
- Verify price rules are active
- Review booking details for correct dates

---

## 📚 Additional Resources

### Keyboard Shortcuts
- **Ctrl+N**: New booking (in Booking panel)
- **Ctrl+F**: Focus search field
- **Ctrl+R**: Refresh current panel
- **Ctrl+P**: Print (in reports)
- **Ctrl+S**: Save (in edit dialogs)
- **Ctrl+Q**: Logout
- **F5**: Refresh dashboard

### Best Practices
1. **Daily Routine**:
   - Check dashboard for today's arrivals/departures
   - Perform check-ins and check-outs promptly
   - Update room status as rooms are cleaned
   - Review daily closure each morning

2. **Weekly Tasks**:
   - Review outstanding invoices
   - Generate weekly revenue reports
   - Check room maintenance status
   - Update pricing for upcoming periods

3. **Monthly Tasks**:
   - Generate monthly financial reports
   - Review and adjust price rules
   - Analyze occupancy rates
   - Backup database
   - Review user access and roles

4. **Data Management**:
   - Regular database backups (daily recommended)
   - Archive old bookings (annually)
   - Clean up cancelled bookings (monthly)
   - Update guest information as needed

---

## System Information

**Software Version**: 1.0
**Release Date**: January 2026
**Last Updated**: 18 January 2026
**Database Version**: 1.0
**Supported Java**: 17, 21
**Build**: Production

---
## Documentation
For detailed documentation, visit [the website](https://giovyangy.github.io/Hotel-Booking-System/index.html). 

---
## 📞 Contact
Developer Giovanni Angileri

For bug reports, support, source code, [contact me here](https://giovyangy.github.io/Lebenlauf/index.html#kontakt)
---

**© 2026 Hotel Booking Management System. All rights reserved.**
