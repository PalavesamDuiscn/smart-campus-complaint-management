# Smart Campus Complaint Management System

A local Java Swing + MySQL MVP for campus complaints. Students register, log in, submit complaints, and see their complete history. Administrators log in separately, filter complaints, update their status, and optionally assign staff.

## Prerequisites

- JDK 17+
- Maven 3.9+
- MySQL 8+

## Setup and run

1. Create the database by running `complaints_db.sql` in MySQL Workbench or: `mysql -u root -p < complaints_db.sql`.
2. Edit `src/main/resources/db.properties` with the local MySQL username/password. The database URL is already configured for `localhost:3306`.
3. Start the program: `mvn clean compile exec:java`.

Default administrator: `admin@campus.local` / `Admin@123`.

## Project layout

- `model` — immutable domain objects and dropdown enums.
- `dao` — JDBC only; all database values are bound through `PreparedStatement`.
- `service` — validation, password hashing, and workflow logic.
- `App.java` — simple Swing login, student, and admin screens.

## Demo flow

1. Register a student and log in.
2. Submit an Electrical/Wi-Fi/etc. complaint and refresh history.
3. Log in as the default admin.
4. Filter complaints, assign a staff member, and move the status through the workflow.

## Security notes

Passwords use BCrypt. The seeded admin credential is for a hackathon demo; change it before any real deployment. Database credentials are deliberately local and should not be committed with real passwords.
