# ✈️ Airline Management System (JSP + Servlets + MySQL)

## 📘 Overview

The **Airline Management System** is a simple Java web-based application built using **JSP**, **Servlets**, and **MySQL**.
It allows administrators or users to:

* Add and manage flights
* Register passengers
* Book flights
* View existing bookings

This project follows the **MVC pattern** with `model`, `dao`, and `servlet` packages.

---

## 🗂️ Project Structure

```
AirlineManagementSystem/
├─ src/
│  ├─ model/
│  │   ├─ Flight.java
│  │   ├─ Passenger.java
│  │   └─ Booking.java
│  ├─ dao/
│  │   ├─ DBConnection.java
│  │   ├─ FlightDAO.java
│  │   ├─ PassengerDAO.java
│  │   └─ BookingDAO.java
│  └─ servlet/
│      ├─ FlightServlet.java
│      ├─ PassengerServlet.java
│      ├─ BookingServlet.java
│      └─ ViewBookingsServlet.java
├─ WebContent/
│  ├─ index.jsp
│  ├─ addFlight.jsp
│  ├─ viewFlights.jsp
│  ├─ addPassenger.jsp
│  ├─ bookFlight.jsp
│  ├─ viewBookings.jsp
│  └─ WEB-INF/
│       └─ web.xml
└─ lib/
    └─ mysql-connector-j.jar
```

---

## ⚙️ Requirements

* **Java JDK 8 or higher**
* **Eclipse IDE for Enterprise Java Developers**
* **Apache Tomcat 9.0+**
* **MySQL Server**
* **MySQL Connector/J** (JAR file in `/lib`)

---

## 🏗️ Setup Instructions

### Step 1: Database Setup

1. Open MySQL and create the database:

   ```sql
   CREATE DATABASE airline_db;
   USE airline_db;
   ```
2. Create the required tables:

   ```sql
   CREATE TABLE flights (
       flight_id INT AUTO_INCREMENT PRIMARY KEY,
       flight_number VARCHAR(50),
       source VARCHAR(50),
       destination VARCHAR(50),
       total_seats INT,
       available_seats INT
   );

   CREATE TABLE passengers (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100),
       email VARCHAR(100)
   );

   CREATE TABLE bookings (
       booking_id INT AUTO_INCREMENT PRIMARY KEY,
       passenger_id INT,
       flight_id INT,
       FOREIGN KEY (passenger_id) REFERENCES passengers(id),
       FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
   );
   ```

---

### Step 2: Configure the Project in Eclipse

1. Open Eclipse → **File → Import → Existing Projects into Workspace**
2. Select your extracted project folder (`AirlineManagementSystem`)
3. Right-click project → **Properties → Project Facets**

   * Enable **Dynamic Web Module** (3.1 or 4.0)
   * Enable **Java** (1.8+)
   * Disable **Application Client Module**
4. Go to **Targeted Runtimes → Select Apache Tomcat v9.0**
5. Add `mysql-connector-j.jar` to:

   * `WebContent/WEB-INF/lib`
   * And to **Build Path → Libraries**

---

### Step 3: Run the Project

1. Open the **Servers** tab in Eclipse:

   * If not visible: `Window → Show View → Servers`
2. Add **Apache Tomcat v9.0**
3. Right-click Tomcat → **Add and Remove... → Add AirlineManagementSystem**
4. Start Tomcat → **Run on Server**

---

## 🌐 Access the Application

Once deployed successfully:

* Open browser and visit:

  ```
  http://localhost:8080/AirlineManagementSystem/
  ```

  or

  ```
  http://localhost:8080/AirlineManagementSystem/index.jsp
  ```

---

## 🧩 Features

| Module                  | Description                                       |
| ----------------------- | ------------------------------------------------- |
| ✈️ Flight Management    | Add and view flights with total & available seats |
| 👥 Passenger Management | Register new passengers                           |
| 🪪 Booking System       | Book flights for passengers                       |
| 📄 View Bookings        | See all existing bookings                         |

---

## 🛠️ Troubleshooting
404 Error (Not Found)
→ Make sure project is a *Dynamic Web Project* and deployed to Tomcat.

Red X Marks in Eclipse
→ Add Tomcat runtime and MySQL JAR to Build Path.

Database Connection Error
→ Verify credentials in `DBConnection.java` and ensure MySQL is running.

---

## 🧑‍💻 Author

V VAMSHI
Developed as part of a Java Web Development learning project.

---

## 📜 License

This project is open-source for educational purposes.
Feel free to modify and improve.

