# Chef Booking System

A full-stack Java web application that allows users to search and book professional chefs based on city, speciality, and availability. The system provides separate modules for Users, Chefs, and Administrators with complete booking management functionality.

## Features

### User Module
- User Registration and Login
- Search chefs by city and speciality
- Book chefs for events and occasions
- View booking history
- Change password functionality

### Chef Module
- Chef Registration and Login
- Manage chef profile and availability
- View booking requests
- Track approved and pending bookings
- Change password functionality

### Admin Module
- Approve or reject chef registrations
- Approve or reject booking requests
- View all registered users
- Monitor bookings and platform activities

## Technologies Used

- Java
- JSP
- Servlets
- JDBC
- MySQL
- HTML
- CSS
- JavaScript
- Apache Tomcat

## Project Structure

```
src/
├── com.heet.chef
│   ├── Admin.java
│   ├── User.java
│   ├── Chef.java
│   ├── Book.java
│   └── Registration and Authentication Classes
│
├── com.heet.db
│   └── ConnectData.java
│
WebContent/
├── HTML Pages
├── JSP Pages
├── CSS
├── JavaScript
├── Images
└── WEB-INF
```

## Workflow

1. Users register and login to the platform.
2. Chefs register and wait for admin approval.
3. Users search chefs by city or speciality.
4. Users submit booking requests.
5. Admin reviews and approves or rejects bookings.
6. Users and chefs can track booking status.

## Setup Instructions

1. Clone the repository

```bash
git clone https://github.com/yourusername/chef-booking-system.git
```

2. Import the project into Eclipse IDE.

3. Configure Apache Tomcat Server.

4. Create MySQL database and update database credentials in:

```text
src/com/heet/db/ConnectData.java
```

5. Run the project on Tomcat server.

## Future Enhancements

- Email Notifications
- Payment Gateway Integration
- Rating and Review System
- JWT Authentication
- REST API Support
- Responsive UI using Bootstrap or React

## Author

**Heet Jain**