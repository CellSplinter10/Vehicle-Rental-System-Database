
---

# Vehicle Rental System - Database Design & SQL

A simplified database management system designed to handle users, vehicle inventories, and rental bookings. This project demonstrates proficiency in ERD modeling, relational database logic, and advanced SQL querying.

---

## 📊 Database Design (ERD)

The database architecture follows a relational model ensuring data consistency.

* **ERD Link:** https://lucid.app/lucidchart/0ba8f626-3cb9-42da-9344-e65e48340dc5/edit?viewport_loc=411%2C-217%2C1429%2C1048%2C0_0&invitationId=inv_ea6dc5a5-0c5e-4656-b8f2-cd9f291e105f

* **Key Relationships:**
* `Users` (1) ↔ (M) `Bookings`
* `Vehicles` (1) ↔ (M) `Bookings`
* `Bookings` (1) ↔ (1) `Users`
* `Bookings` (1) ↔ (1) `Vehicles`

---



