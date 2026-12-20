# 🐞 BugTrace – Software Bug Tracking & Debugging Platform

BugTrace is a web-based Software Bug Tracking and Debugging Platform developed using Java, Jakarta Servlets, JSP, JDBC and MySQL.

The application helps software teams report bugs, assign them to developers, track their progress, verify fixes and collaborate through discussions.

## 🚀 Features

### Admin
- Admin registration and login.
- Admin dashboard with bug statistics.
- Create, edit and manage projects.
- Register Developers and Testers.
- Add and remove project members.
- View all reported bugs.
- Assign bugs to Developers.
- View bug details and status history.

### Developer
- Developer login and dashboard.
- View assigned bugs.
- Update bug status.
- Mark bugs as In Progress or Fixed.
- Participate in bug discussions.

### Tester
- Tester login and dashboard.
- Report software bugs.
- View reported bugs.
- Verify fixed bugs.
- Reopen unresolved bugs.
- Participate in bug discussions.

### Additional Features
- Role-Based Access Control (RBAC).
- Password hashing using PBKDF2.
- Session management and secure logout.
- SQL injection prevention using PreparedStatement.
- Search and filter bugs.
- Dashboard statistics.
- Bug status history.
- Bug comments and discussions.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java 25 | Backend programming |
| Jakarta Servlets | Request handling |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| MySQL | Database |
| HTML5 | Page structure |
| CSS3 | Styling |
| JavaScript | Client-side functionality |
| Apache Tomcat 11 | Web server |
| Eclipse IDE | Development environment |

## 🏗️ Architecture

BugTrace follows the MVC architecture with DAO and Service layers.

- **Model:** Represents application data.
- **View:** JSP pages for the user interface.
- **Controller:** Jakarta Servlets handle requests.
- **DAO:** Handles database operations.
- **Service:** Contains application business logic.

## 🗄️ Database

Database name: `bugtrace_db`

Main database tables:

1. users
2. projects
3. project_members
4. bugs
5. bug_assignments
6. bug_comments
7. bug_attachments
8. bug_status_history

## ⚙️ Installation and Setup

### Prerequisites

- Java JDK 25
- Eclipse IDE
- Apache Tomcat 11
- MySQL Server
- MySQL Workbench

### Setup Instructions

1. Clone or download the BugTrace project.
2. Import the project into Eclipse as an existing project.
3. Create a MySQL database named `bugtrace_db`.
4. Create the required database tables.
5. Configure your database connection in the project.
6. Add the MySQL Connector/J library.
7. Configure Apache Tomcat 11 in Eclipse.
8. Run the project on the Tomcat server.

Open the application:

`http://localhost:8081/BugTrace/`

## 👥 User Roles

| Role | Responsibilities |
|---|---|
| Admin | Project and user management, bug assignment |
| Developer | Bug fixing and status updates |
| Tester | Bug reporting, verification and reopening |

## 🔄 Bug Status Workflow

`NEW → ASSIGNED → IN_PROGRESS → FIXED → VERIFIED → CLOSED`

If a reported issue still exists, the Tester can reopen it.

## 🔐 Security

- Password hashing using PBKDF2WithHmacSHA256.
- Session fixation protection.
- Secure logout and session invalidation.
- Role-based authorization.
- PreparedStatements for database queries.
- HTML output escaping.

## 👨‍💻 Developer

**J Vamsi Krishna**

MCA Graduate | Java Developer

## 📌 Project

**Project Name:** BugTrace  
**Project Type:** Java Web Application  
**Domain:** Software Bug Tracking and Debugging