# 🌸 Majapahit Reservation System

A comprehensive room reservation platform for Teknik Informatika ITS, built with JSP, Servlets, and PostgreSQL. Students can view room availability and manage their reservation requests, while administrators can approve or reject them and manage room data.

## 📋 Table of Contents

- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [User Accounts](#user-accounts)
- [CRUD Operations](#crud-operations)
- [Deployment](#deployment)
- [Troubleshooting](#troubleshooting)

## ✨ Features

### Student Features
- 👁️ View room list and availability
- ➕ Submit room reservation requests
- 📋 View status of reservation requests
- ✏️ Edit pending reservation requests
- ❌ Cancel/delete reservation requests

### Admin Features
- 📊 View all reservation requests
- ✅ Approve reservation requests
- ❌ Reject reservation requests
- 🏢 Add new rooms
- 🔧 Update room status (available, booked, maintenance)

## 🛠️ Technology Stack

- **Backend:** Java Servlets, JSP (Jakarta EE)
- **Database:** PostgreSQL 14+
- **Server:** Apache Tomcat 9.0+
- **Build Tool:** Maven
- **Frontend:** TailwindCSS (CDN)
- **JDBC Driver:** PostgreSQL JDBC 42.6.0

## 📁 Project Structure

```
jsp-project/
├── pom.xml                                 # Maven configuration
├── sql/
│   ├── schema.sql                          # Database schema
│   └── seed_data.sql                       # Sample data
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── majapahit/
│       │           ├── dao/                # Data Access Objects
│       │           │   ├── UserDAO.java
│       │           │   ├── RoomDAO.java
│       │           │   └── ReservationDAO.java
│       │           ├── model/              # Entity models
│       │           │   ├── User.java
│       │           │   ├── Room.java
│       │           │   └── Reservation.java
│       │           ├── servlet/            # Servlets
│       │           │   ├── LoginServlet.java
│       │           │   ├── LogoutServlet.java
│       │           │   ├── RoomServlet.java
│       │           │   ├── ReservationServlet.java
│       │           │   └── AdminServlet.java
│       │           └── util/               # Utility classes
│       │               └── DBUtil.java
│       ├── resources/
│       │   └── database.properties         # Database configuration
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml                 # Web application config
│           ├── META-INF/
│           │   └── context.xml             # Context configuration
│           ├── index.jsp                   # Landing page
│           ├── login.jsp                   # Login page
│           ├── student_dashboard.jsp       # Student dashboard
│           ├── admin_dashboard.jsp         # Admin dashboard
│           ├── room_list.jsp               # Room listing
│           ├── request_form.jsp            # New reservation form
│           ├── edit_request.jsp            # Edit reservation form
│           ├── manage_rooms.jsp            # Admin room management
│           └── admin_request_list.jsp      # Admin request management
└── README.md
```

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

1. **Java Development Kit (JDK) 8 or higher**
   - Download: https://www.oracle.com/java/technologies/downloads/
   - Verify: `java -version`

2. **Apache Maven 3.6+**
   - Download: https://maven.apache.org/download.cgi
   - Verify: `mvn -version`

3. **PostgreSQL 12+**
   - Download: https://www.postgresql.org/download/
   - Verify: `psql --version`

4. **Apache Tomcat 9.0+**
   - Download: https://tomcat.apache.org/download-90.cgi
   - Extract to a directory (e.g., `C:\apache-tomcat-9.0.XX`)

5. **Git (optional, for cloning)**
   - Download: https://git-scm.com/downloads

## 🚀 Installation & Setup

### Step 1: Clone or Download the Project

```bash
# If using Git
git clone <repository-url>
cd jsp-project

# Or download and extract the ZIP file
```

### Step 2: Configure Database Properties

Edit `src/main/resources/database.properties`:

```properties
db.url=jdbc:postgresql://localhost:5432/majapahit_db
db.username=postgres
db.password=your_password_here
```

## 🗄️ Database Setup

### Step 1: Create Database

Open PostgreSQL command line (psql) or pgAdmin:

```bash
# Open psql
psql -U postgres

# Create database
CREATE DATABASE majapahit_db;

# Connect to database
\c majapahit_db
```

### Step 2: Run Schema Script

```bash
# From psql
\i 'D:/ITS/Mata Kuliah/Pemrograman Web/jsp-project/sql/schema.sql'

# Or using command line
psql -U postgres -d majapahit_db -f sql/schema.sql
```

### Step 3: Load Sample Data

```bash
# From psql
\i 'D:/ITS/Mata Kuliah/Pemrograman Web/jsp-project/sql/seed_data.sql'

# Or using command line
psql -U postgres -d majapahit_db -f sql/seed_data.sql
```

### Step 4: Verify Database

```sql
-- Check tables
\dt

-- View users
SELECT * FROM users;

-- View rooms
SELECT * FROM rooms;

-- View reservations
SELECT * FROM reservations;
```

## 🏃 Running the Application

### Option 1: Using Maven & Tomcat Plugin

```bash
# Clean and package the application
mvn clean package

# Run using Tomcat Maven Plugin
mvn tomcat7:run

# Access at: http://localhost:8080/majapahit
```

### Option 2: Deploy to Standalone Tomcat

```bash
# 1. Build the WAR file
mvn clean package

# 2. Copy WAR to Tomcat
# The WAR file will be in target/majapahit-reservation.war
# Copy it to: <TOMCAT_HOME>/webapps/

# 3. Start Tomcat
# Windows: <TOMCAT_HOME>\bin\startup.bat
# Linux/Mac: <TOMCAT_HOME>/bin/startup.sh

# 4. Access at: http://localhost:8080/majapahit-reservation/
```

### Option 3: Using IDE (Eclipse/IntelliJ IDEA)

#### Eclipse with Eclipse IDE for Enterprise Java Developers:

1. Import project: `File > Import > Existing Maven Projects`
2. Right-click project > `Run As > Run on Server`
3. Select Tomcat server and click Finish

#### IntelliJ IDEA:

1. Open project folder
2. Configure Tomcat: `Run > Edit Configurations > + > Tomcat Server > Local`
3. Add artifact deployment: `Deployment > + > Artifact > majapahit-reservation:war`
4. Click Run

## 👥 User Accounts

Default accounts provided in `seed_data.sql`:

### Admin Accounts
| Username | Password   | Role  |
|----------|------------|-------|
| admin    | admin123   | admin |
| admin2   | admin123   | admin |

### Student Accounts
| Username  | Password    | Full Name       | Role    |
|-----------|-------------|-----------------|---------|
| student1  | student123  | Budi Santoso    | student |
| student2  | student123  | Ani Wijaya      | student |
| student3  | student123  | Candra Dewi     | student |
| student4  | student123  | Deni Pratama    | student |

## 📝 CRUD Operations

### Student Operations (8 CRUD actions total)

1. **Read - View room list and availability**
   - Path: `rooms?action=available`
   - View all available rooms for booking

2. **Create - Submit reservation request**
   - Path: `reservations?action=new`
   - Create new room reservation

3. **Read - View reservation status**
   - Path: `reservations?action=list`
   - View all personal reservations

4. **Update - Edit reservation request**
   - Path: `reservations?action=edit&id=X`
   - Edit pending reservations only

5. **Delete - Cancel reservation**
   - Path: `reservations?action=delete&id=X`
   - Delete reservation requests

### Admin Operations

6. **Read - View all requests**
   - Path: `admin?action=listRequests`
   - View all reservation requests

7. **Update - Approve/Reject requests**
   - Path: `admin` (POST with action=updateStatus)
   - Change status: pending → approved/rejected

8. **Create - Add new room**
   - Path: `rooms` (POST with action=create)
   - Add new rooms to system

9. **Update - Edit room status**
   - Path: `rooms` (POST with action=updateStatus)
   - Update room availability status

## 🌐 Deployment

### Local Testing

1. Follow the "Running the Application" steps above
2. Access at `http://localhost:8080/majapahit/`

### Production Deployment Options

#### Option 1: Traditional Tomcat Server

1. Set up a Linux server (Ubuntu/CentOS)
2. Install Java, Tomcat, and PostgreSQL
3. Configure firewall and security groups
4. Deploy WAR file to Tomcat webapps
5. Configure domain and SSL certificate

#### Option 2: Cloud Platform (Heroku, AWS, etc.)

**Heroku:**
```bash
# Install Heroku CLI and login
heroku create majapahit-reservation

# Add PostgreSQL addon
heroku addons:create heroku-postgresql:hobby-dev

# Update database.properties with Heroku DATABASE_URL
# Deploy
git push heroku main
```

**AWS Elastic Beanstalk:**
1. Create Elastic Beanstalk application (Tomcat platform)
2. Create RDS PostgreSQL instance
3. Upload WAR file via console or CLI
4. Configure environment variables for database connection

#### Option 3: Docker Deployment

Create `Dockerfile`:
```dockerfile
FROM tomcat:9-jdk11
COPY target/majapahit-reservation.war /usr/local/tomcat/webapps/
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

Build and run:
```bash
docker build -t majapahit-reservation .
docker run -p 8080:8080 majapahit-reservation
```

## 🔧 Troubleshooting

### Database Connection Issues

**Problem:** Unable to connect to PostgreSQL
```
Solution:
1. Verify PostgreSQL is running: systemctl status postgresql (Linux) or Services (Windows)
2. Check database.properties has correct credentials
3. Ensure PostgreSQL is listening on localhost:5432
4. Check pg_hba.conf for connection permissions
```

### Tomcat Deployment Issues

**Problem:** Application not deploying
```
Solution:
1. Check Tomcat logs: <TOMCAT_HOME>/logs/catalina.out
2. Verify WAR file is built correctly: mvn clean package
3. Ensure no port conflicts (8080 already in use)
4. Check Tomcat user permissions
```

### Page Not Found (404)

**Problem:** Getting 404 errors
```
Solution:
1. Verify context path: /majapahit-reservation/ or /majapahit/
2. Check welcome-file-list in web.xml
3. Ensure servlets are properly mapped
4. Clear browser cache
```

### Servlet Errors

**Problem:** Servlet class not found
```
Solution:
1. Rebuild project: mvn clean install
2. Verify servlet dependencies in pom.xml
3. Check package names match servlet mappings
4. Ensure classes are in WEB-INF/classes or lib
```

### Login Issues

**Problem:** Cannot login with credentials
```
Solution:
1. Verify seed_data.sql was executed
2. Check users table: SELECT * FROM users;
3. Verify password matches (no hashing in demo)
4. Check session configuration in web.xml
```

## 📸 Screenshots

Access the following pages after deployment:

- **Home:** `http://localhost:8080/majapahit/`
- **Login:** `http://localhost:8080/majapahit/login.jsp`
- **Student Dashboard:** Login as student1
- **Admin Dashboard:** Login as admin
- **Room List:** `http://localhost:8080/majapahit/rooms?action=available`

## 📄 License

This project is created for educational purposes as part of Pemrograman Web course at Teknik Informatika ITS.

## 👨‍💻 Development

### Adding New Features

1. Create model class in `src/main/java/com/majapahit/model/`
2. Create DAO class in `src/main/java/com/majapahit/dao/`
3. Create servlet in `src/main/java/com/majapahit/servlet/`
4. Create JSP view in `src/main/webapp/`
5. Rebuild and test

### Database Migrations

To add new tables or columns:
1. Update `sql/schema.sql`
2. Create migration script
3. Apply to database
4. Update corresponding Java models and DAOs

## 🆘 Support

For issues or questions:
1. Check Tomcat logs in `<TOMCAT_HOME>/logs/`
2. Check browser console for JavaScript errors
3. Verify database connectivity using psql
4. Review servlet error messages

---

**Built with ❤️ for Teknik Informatika ITS**

🌸 Majapahit Reservation System - Making room booking simple and efficient!
