# 🫒 Antioxidant — Olive Oil Processing & Quality Management System

<div align="center">

![Home Page](images/Home_Page.png)

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Servlets-007396?style=for-the-badge&logo=java&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Apache_Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

*A full-stack Java EE web application for managing antioxidant extraction, centrifugation, sustainability analysis, and quality assurance in olive oil production.*

</div>

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
- [System Modules](#-system-modules)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Database Schema](#-database-schema)
- [Getting Started](#-getting-started)
- [Usage Workflow](#-usage-workflow)
- [Screenshots](#-screenshots)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🧾 Overview

The **Antioxidant Web Application** is a comprehensive Java EE platform built to support researchers and engineers in managing the full lifecycle of **olive oil antioxidant extraction** from olive oil processing waste (OPW). The system digitizes and automates:

- **Centrifugation** process monitoring and data recording
- **Antioxidant isolation** analysis using total phenolic (TP) measurements
- **Sustainability** tracking of the extraction process
- **Antioxidant Quality Assurance (QA)** result validation
- **Admin control** over all registered users and reports

The platform is built around the real-world process of recovering phenolic compounds from olive oil waste using methods such as ultrasound-assisted extraction, membrane extraction, and subcritical water extraction.

---

## ✨ Key Features

| Feature | Description |
|---|---|
| 🔐 Role-Based Login | Separate login portals for Centrifugation, Antioxidant, Sustainability, QA, and Admin roles |
| 📤 CSV Data Upload | Upload experimental CSV datasets per module |
| 📊 Data Visualization | View uploaded and calculated datasets per module |
| ⚙️ Automated Processing | Server-side Java Servlets compute isolation results from uploaded centrifugation data |
| 📋 Reports | Generate and view detailed isolation/QA reports per record |
| 👑 Admin Dashboard | Admin can manage all users, view all reports, and perform registrations |
| 📱 Responsive Design | Mobile-friendly UI using Bootstrap across all modules |

---

## 🧩 System Modules

### 🌀 Centrifugation Module
Manages the decanter centrifuge phase of olive oil extraction.
- User login & registration (`cn_log.jsp`, `cn_reg.jsp`)
- Upload centrifugation measurement data (CSV)
- View uploaded data and check status
- Key parameters: pH, moisture, antioxidant level, acid value, total phenolic, total solids, nitrogen, organic content

### 🧪 Antioxidant Isolation Module
Handles the extraction and isolation of phenolic antioxidants.
- User login & registration (`an_log.jsp`, `an_reg.jsp`)
- Upload OPW experimental data
- Automatically cross-references centrifugation data to compute isolation results
- View isolation reports with processing status

### ♻️ Sustainability Module
Tracks sustainability metrics of the extraction biorefinery process.
- User login & registration (`sus_log.jsp`, `sus_reg.jsp`)
- Upload sustainability measurement data
- View and report sustainability results

### 🧬 Antioxidant QA Module
Quality assurance review of antioxidant extraction results.
- User login & registration (`anqa_log.jsp`, `anqa_reg.jsp`)
- View QA data and perform result validation
- QA result reports per sample

### 🛡️ Admin Module
Central management panel for administrators.
- Full access to all user registrations across all modules
- View and manage all uploaded reports (Centrifugation, Antioxidant, Sustainability, QA)
- Data upload with administrative privileges
- Dashboard with tabular reports (`ad_pg.jsp`)

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| **Frontend** | JSP, HTML5, CSS3, Bootstrap 4/5, Font Awesome, jQuery, Owl Carousel |
| **Backend** | Java EE (Servlets), JSP (JavaServer Pages) |
| **Database** | MySQL (via JDBC) |
| **Server** | Apache Tomcat |
| **IDE** | Eclipse IDE for Enterprise Java Developers |
| **Build** | Eclipse Dynamic Web Project |

---

## 📂 Project Structure

```
Antioxidant/
│
├── src/
│   └── Antioxidant/                  # Java Servlet classes
│       ├── an_check.java             # Antioxidant isolation processing logic
│       ├── an_login.java             # Antioxidant login handler
│       ├── an_reg.java               # Antioxidant registration handler
│       └── an_upload.java            # File upload handler for antioxidant data
│
├── WebContent/
│   │
│   ├── index.jsp                     # Landing page (Olive module selector)
│   │
│   ├── cn_*.jsp                      # Centrifugation module pages
│   │   ├── cn_log.jsp                # Login
│   │   ├── cn_reg.jsp                # Registration
│   │   ├── cn_pg.jsp                 # Dashboard
│   │   ├── cn_upload.jsp             # Data upload
│   │   ├── cn_dataview.jsp           # View uploaded data
│   │   └── cn_viewcheck.jsp          # Check processing status
│   │
│   ├── an_*.jsp                      # Antioxidant isolation module pages
│   │   ├── an_log.jsp / an_reg.jsp
│   │   ├── an_pg.jsp                 # Dashboard
│   │   ├── an_upload.jsp / an_dataview.jsp
│   │   └── an_viewresult.jsp         # Isolation result report
│   │
│   ├── sus_*.jsp                     # Sustainability module pages
│   ├── anqa_*.jsp                    # Antioxidant QA module pages
│   │
│   ├── ad_*.jsp                      # Admin module pages
│   │   └── ad_pg.jsp                 # Admin dashboard (all modules)
│   │
│   ├── dataset/                      # Sample CSV datasets
│   │   ├── datasetadmin.csv
│   │   └── datasetcentrifugation.csv
│   │
│   ├── assets/ assets1-3/            # Module-specific frontend assets
│   ├── css/ css1-7/                  # Stylesheets per module
│   ├── js/ js1, js4-6/              # JavaScript libraries
│   │
│   └── WEB-INF/
│       └── lib/                      # JAR dependencies (JDBC, etc.)
│
├── .classpath
└── .project
```

---

## 🗄️ Database Schema

The application uses a **MySQL** database with the following core tables:

| Table | Description |
|---|---|
| `cn_upload` | Raw centrifugation input data uploaded by centrifugation users |
| `cn_calc` | Calculated/processed centrifugation results |
| `an_upload` | Antioxidant experimental data |
| `an_calc` | Computed antioxidant isolation results |
| `sus_upload` | Sustainability measurement data |
| `sus_calc` | Computed sustainability results |
| `anqa_upload` | QA module input data |
| `anqa_calc` | QA analysis results |

> **Key columns (centrifugation/antioxidant tables):** `id`, `ph`, `moisture`, `antioxidant`, `acid_value`, `total_phenolic`, `pre_value`, `total_solid`, `nitrogen`, `organic`, `status`, `material`

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

- ☕ **Java JDK 8+**
- 🐱 **Apache Tomcat 9.x**
- 🐬 **MySQL Server 5.7+**
- 🌒 **Eclipse IDE** (Enterprise Java & Web Tools)
- 🔌 **MySQL JDBC Connector** JAR (place in `WEB-INF/lib/`)

---

### 1. Clone the Repository

```bash
git clone https://github.com/sibi2904/Antioxidant.git
cd Antioxidant
```

### 2. Set Up the Database

Open MySQL and run the following to create the database:

```sql
CREATE DATABASE antioxidant_db;
USE antioxidant_db;

-- Centrifugation tables
CREATE TABLE cn_upload (
    id VARCHAR(50),
    ph VARCHAR(50),
    moisture VARCHAR(50),
    antioxidant VARCHAR(50),
    acid_value VARCHAR(50),
    total_phenolic VARCHAR(50),
    pre_value VARCHAR(50),
    total_solid VARCHAR(50),
    nitrogen VARCHAR(50),
    organic VARCHAR(50)
);

CREATE TABLE cn_calc LIKE cn_upload;
ALTER TABLE cn_calc ADD COLUMN status VARCHAR(50);

-- Antioxidant tables
CREATE TABLE an_upload LIKE cn_upload;
CREATE TABLE an_calc LIKE cn_calc;
ALTER TABLE an_calc ADD COLUMN material VARCHAR(50);

-- Repeat for sus_upload, sus_calc, anqa_upload, anqa_calc
```

### 3. Configure Database Connection

Edit the database helper class at `src/database/db.java`:

```java
// Update these values to match your MySQL setup
private static final String URL = "jdbc:mysql://localhost:3306/antioxidant_db";
private static final String USER = "your_mysql_username";
private static final String PASSWORD = "your_mysql_password";
```

### 4. Import into Eclipse

1. Open **Eclipse IDE**
2. Go to **File → Import → Existing Projects into Workspace**
3. Select the cloned project folder
4. Ensure **Apache Tomcat** is configured as the target runtime
5. Add the **MySQL JDBC JAR** to `WebContent/WEB-INF/lib/`

### 5. Deploy on Tomcat

1. Right-click the project → **Run As → Run on Server**
2. Select your configured **Apache Tomcat** instance
3. Click **Finish**

### 6. Access the Application

```
http://localhost:8080/Antioxidant/index.jsp
```

---

## 🔄 Usage Workflow

```
┌─────────────────────────────────────────────────────────┐
│                    Landing Page (index.jsp)              │
│         Choose a module: CN | AN | SUS | QA | ADMIN     │
└──────────────┬──────────────────────────────────────────┘
               │
       ┌───────▼────────┐
       │  Login / Signup │
       └───────┬────────┘
               │
       ┌───────▼──────────────────────────────────────────┐
       │  Module Dashboard                                 │
       │  1. Upload CSV data                               │
       │  2. View uploaded data                            │
       │  3. Check / Generate results (Isolation/QA)       │
       │  4. View reports                                  │
       └──────────────────────────────────────────────────┘
```

**Typical Research Flow:**
1. **Centrifugation User** uploads raw olive oil processing data
2. **Antioxidant User** uploads their experimental measurements; the system cross-references centrifugation data and computes the **isolation result**
3. **Sustainability User** records and views environmental metrics
4. **QA User** reviews results for quality compliance
5. **Admin** oversees all modules and generates comprehensive reports

---

## 🖼️ Screenshots

> _Screenshots of each module can be added here._

| Landing Page | Centrifugation Dashboard | Antioxidant Result |
|:---:|:---:|:---:|
| _(index.jsp)_ | _(cn_pg.jsp)_ | _(an_viewresult.jsp)_ |

---

## 🤝 Contributing

Contributions are welcome! To contribute:

1. **Fork** the repository
2. Create your feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Commit** your changes:
   ```bash
   git commit -m "Add: description of your change"
   ```
4. **Push** to the branch:
   ```bash
   git push origin feature/your-feature-name
   ```
5. Open a **Pull Request**

Please ensure your code follows the existing Java Servlet architecture and that any new module follows the `login → dashboard → upload → view → report` pattern.

---

## 📄 License

This project is open-source. Feel free to use and modify it with appropriate attribution.

---

## 👤 Author

**sibi2904**
- GitHub: [@sibi2904](https://github.com/sibi2904)
- Repository: [Antioxidant](https://github.com/sibi2904/Antioxidant)

---

<div align="center">

*Built with ☕ Java EE · 🐱 Apache Tomcat · 🐬 MySQL*

</div>
