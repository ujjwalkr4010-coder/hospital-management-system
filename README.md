# 🏥 Hospital Management System
### BCA Group Project | Advanced Java

A complete web-based Hospital Management System built with:
**Java Servlets + JSP + Hibernate ORM + MySQL + Bootstrap 5**

---

## 👥 Group Members
| Member | Role |
|--------|------|
| Member 1 | Admin Module + Database Design |
| Member 2 | Doctor Module + Hibernate/DAO Layer |
| Member 3 | Patient Module + UI/Frontend |

---

## 🏗️ Project Architecture (MVC)

```
HospitalManagementSystem/
├── src/main/java/com/hospital/
│   ├── entity/          ← Model Layer (Hibernate Entities)
│   │   ├── Admin.java
│   │   ├── Doctor.java
│   │   ├── Patient.java
│   │   ├── Department.java
│   │   ├── Appointment.java
│   │   ├── Prescription.java
│   │   ├── Billing.java
│   │   └── LoginAudit.java
│   ├── dao/             ← Data Access Layer (CRUD operations)
│   │   ├── AdminDAO.java
│   │   ├── DoctorDAO.java
│   │   ├── PatientDAO.java
│   │   ├── DepartmentDAO.java
│   │   ├── AppointmentDAO.java
│   │   ├── PrescriptionDAO.java
│   │   └── BillingDAO.java
│   ├── service/         ← Business Logic Layer
│   │   ├── AdminService.java
│   │   ├── DoctorService.java
│   │   ├── PatientService.java
│   │   ├── AppointmentService.java
│   │   ├── PrescriptionService.java
│   │   ├── BillingService.java
│   │   └── DepartmentService.java
│   ├── servlet/         ← Controller Layer (Servlets)
│   │   ├── AdminLoginServlet.java
│   │   ├── AdminDashboardServlet.java
│   │   ├── AddDoctorServlet.java
│   │   ├── UpdateDoctorServlet.java
│   │   ├── DeleteDoctorServlet.java
│   │   ├── DoctorListServlet.java
│   │   ├── DoctorLoginServlet.java
│   │   ├── DoctorDashboardServlet.java
│   │   ├── PatientLoginServlet.java
│   │   ├── PatientDashboardServlet.java
│   │   ├── RegisterPatientServlet.java
│   │   ├── BookAppointmentServlet.java
│   │   ├── CancelAppointmentServlet.java
│   │   ├── AppointmentHistoryServlet.java
│   │   ├── AdminAppointmentsServlet.java
│   │   ├── AdminPatientsServlet.java
│   │   ├── PrescriptionServlet.java
│   │   ├── BillingServlet.java
│   │   └── LogoutServlet.java
│   ├── filter/
│   │   └── CharacterEncodingFilter.java
│   └── util/
│       ├── HibernateUtil.java
│       ├── PasswordUtil.java
│       └── SessionUtil.java
├── src/main/resources/
│   └── hibernate.cfg.xml
├── src/main/webapp/
│   ├── index.jsp
│   ├── css/style.css
│   └── WEB-INF/
│       ├── web.xml
│       └── views/
│           ├── admin/
│           │   ├── login.jsp
│           │   ├── dashboard.jsp
│           │   ├── doctor-list.jsp
│           │   ├── add-doctor.jsp
│           │   ├── update-doctor.jsp
│           │   ├── appointments.jsp
│           │   ├── patient-list.jsp
│           │   └── billing.jsp
│           ├── doctor/
│           │   ├── login.jsp
│           │   ├── dashboard.jsp
│           │   └── add-prescription.jsp
│           ├── patient/
│           │   ├── login.jsp
│           │   ├── register.jsp
│           │   ├── dashboard.jsp
│           │   ├── book-appointment.jsp
│           │   ├── appointment-history.jsp
│           │   ├── prescriptions.jsp
│           │   └── bills.jsp
│           ├── billing/
│           │   └── invoice.jsp
│           └── error.jsp
├── database/
│   └── hospital_db.sql
└── pom.xml
```

---

## 🛠️ Setup Instructions

### Step 1: MySQL Database Setup
```sql
-- Open MySQL Workbench or terminal
mysql -u root -p

-- Run the SQL script
source /path/to/hospital_db.sql;

-- Verify tables created
USE hospital_db;
SHOW TABLES;
```

### Step 2: Configure Database Connection
Edit `src/main/resources/hibernate.cfg.xml`:
```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">YOUR_PASSWORD</property>
```

### Step 3: Build with Maven
```bash
# In project root directory
mvn clean package

# This creates: target/HospitalManagementSystem.war
```

### Step 4: Deploy to Tomcat
1. Copy `target/HospitalManagementSystem.war` to `TOMCAT_HOME/webapps/`
2. Start Tomcat: `TOMCAT_HOME/bin/startup.sh` (Linux/Mac) or `startup.bat` (Windows)
3. Open browser: `http://localhost:8080/HospitalManagementSystem/`

---

## 🚀 How to Run in IntelliJ IDEA

1. **Open Project**: File → Open → Select project folder
2. **Add Tomcat**: Run → Edit Configurations → Add → Tomcat Server → Local
3. **Set Artifact**: In Tomcat config → Deployment tab → Add → Artifact → `HospitalManagementSystem:war`
4. **Set Application Context**: `/HospitalManagementSystem`
5. **Run**: Click the green Run button

## 🚀 How to Run in Eclipse

1. **Import**: File → Import → Maven → Existing Maven Projects
2. **Add Tomcat**: Window → Preferences → Server → Runtime Environments → Add Apache Tomcat
3. **Run on Server**: Right-click project → Run As → Run on Server
4. **Select Tomcat** and click Finish

---

## 🔐 Default Login Credentials

| Role    | Username/Email          | Password   |
|---------|-------------------------|------------|
| Admin   | admin                   | admin123   |
| Doctor  | rajesh@hospital.com     | admin123   |
| Doctor  | priya@hospital.com      | admin123   |
| Patient | rahul@gmail.com         | admin123   |

> **Note**: All sample passwords use the same BCrypt hash for simplicity.
> In production, use unique passwords for each user.

---

## 📊 ER Diagram (Entity Relationships)

```
department (1) ──── (M) doctor
doctor     (1) ──── (M) appointment
patient    (1) ──── (M) appointment
appointment(1) ──── (1) prescription
appointment(1) ──── (1) billing
```

---

## 🔄 Application Workflow

### Patient Flow:
1. Register → Login → Dashboard
2. Search doctors → Book appointment
3. View appointment status
4. After consultation → View prescription
5. View and print bill/invoice

### Doctor Flow:
1. Login → Dashboard
2. View assigned appointments
3. Click "Prescribe" → Add diagnosis + medicines
4. Appointment marked as Completed

### Admin Flow:
1. Login → Dashboard (stats overview)
2. Add/Update/Delete doctors
3. View all patients
4. Manage appointments (confirm/complete/cancel)
5. View billing reports, mark payments

---

## 🎓 Viva Questions & Answers

**Q1: What is MVC architecture?**
A: MVC stands for Model-View-Controller. In our project:
- **Model** = Entity classes (Doctor, Patient, etc.) + DAO layer
- **View** = JSP pages (frontend)
- **Controller** = Servlet classes (handle HTTP requests)

**Q2: What is Hibernate ORM?**
A: Hibernate is an Object-Relational Mapping framework that maps Java objects to database tables. Instead of writing SQL queries manually, we use Java objects and Hibernate generates the SQL automatically.

**Q3: What is SessionFactory in Hibernate?**
A: SessionFactory is a thread-safe, heavyweight object that creates Session objects. It's created once per application (Singleton pattern) and used to open database sessions for CRUD operations.

**Q4: What is BCrypt and why use it for passwords?**
A: BCrypt is a password hashing algorithm. It's secure because:
- It automatically adds a random salt (prevents rainbow table attacks)
- It's computationally slow (prevents brute force)
- The hash is one-way (cannot be reversed)

**Q5: What is session management in Servlets?**
A: HTTP is stateless, so we use HttpSession to maintain user state across requests. When a user logs in, we store their ID and role in the session. On each request, we check the session to verify authentication.

**Q6: What is the difference between doGet() and doPost()?**
A: 
- `doGet()` handles GET requests (reading data, showing pages)
- `doPost()` handles POST requests (form submissions, creating/updating data)
- GET parameters are visible in URL; POST parameters are in request body

**Q7: What is JSTL?**
A: JSP Standard Tag Library. It provides tags like `<c:forEach>`, `<c:if>`, `<c:choose>` to add logic in JSP pages without Java scriptlets, making code cleaner.

**Q8: What is the role of web.xml?**
A: web.xml is the deployment descriptor. It configures:
- Welcome files (index.jsp)
- Session timeout
- Error pages (404, 500)
- Filters (CharacterEncodingFilter)

**Q9: What is @WebServlet annotation?**
A: It maps a Servlet class to a URL pattern without needing web.xml configuration. Example: `@WebServlet("/admin/login")` maps the servlet to `/admin/login` URL.

**Q10: What is connection pooling (C3P0)?**
A: Creating a new database connection for every request is expensive. C3P0 maintains a pool of pre-created connections that are reused, improving performance significantly.

---

## 📝 Technologies Used

| Technology | Version | Purpose |
|------------|---------|---------|
| Java | 11 | Core language |
| Servlets | 4.0 | Controller layer |
| JSP | 2.3 | View layer |
| Hibernate | 5.6 | ORM / Database layer |
| MySQL | 8.x | Database |
| Apache Tomcat | 9.x | Web server |
| Bootstrap | 5.3 | UI framework |
| Maven | 3.x | Build tool |
| BCrypt | 0.4 | Password hashing |
| JSTL | 1.2 | JSP tag library |
