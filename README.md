
 **SmartAttend – Automated Attendance Management System**

SmartAttend is a web-based attendance management application developed as an MCA Semester III Mini Project-II at **S. K. Patel Institute of Management & Computer Studies, Kadi Sarva Vishwavidyalaya**. The project is intended to help educational institutions manage student, teacher, class, subject, timetable and attendance information through a centralized web application.

The application includes separate administrator and teacher areas. It also provides digital attendance workflows that use location verification, face verification with interactive liveness steps, and teacher barcode verification.

> **Project status:** Academic project / ongoing development. Features and setup instructions should be tested against the exact version being published. The database export currently present in the supplied project archive is incomplete; see [Database setup and current limitations](#database-setup-and-current-limitations) before attempting installation.

## Table of contents

- [Objectives](#objectives)
- [Features](#features)
- [User modules](#user-modules)
- [Technology stack](#technology-stack)
- [Project structure](#project-structure)
- [Requirements](#requirements)
- [Local installation](#local-installation)
- [Database setup and current limitations](#database-setup-and-current-limitations)
- [Configuration](#configuration)
- [Running the application](#running-the-application)
- [Security and privacy notes](#security-and-privacy-notes)
- [Known limitations and future improvements](#known-limitations-and-future-improvements)
- [Academic project information](#academic-project-information)
- [Contributing](#contributing)
- [License](#license)

## Objectives

- Reduce manual attendance registers and repetitive record keeping.
- Keep student, teacher, class and subject information in a centralized application.
- Support digital attendance recording and attendance history.
- Provide location-based verification for teacher check-in/check-out workflows.
- Provide face verification with liveness interaction and barcode-based verification options.
- Make attendance information easier for authorized users to review and manage.

## Features

### Administrator features

- Administrator login and dashboard.
- Manage teacher records, including adding, editing, viewing and removing records.
- Register, remove and re-register a teacher's face data.
- Manage student records and student credentials.
- Manage classes and subjects.
- Assign teachers to classes and subjects.
- Manage timetable information.
- Manage student and teacher attendance records.
- View attendance history, reports and student/teacher attendance details.
- Configure available system settings and account/profile information.

### Teacher features

- Teacher login and dashboard.
- View assigned classes and student information.
- Manage/view student information within the teacher area.
- Start student attendance workflows and scan student QR codes.
- View attendance history and attendance-related requests.
- Use the teacher check-in workflow with location verification.
- Verify identity using registered face data and liveness interaction.
- Verify identity using a teacher barcode; the project includes barcode entry/verification pages.
- View teacher attendance records and profile information.

### Attendance and verification

- Digital attendance records stored in MySQL.
- Student attendance sessions and QR-related workflows.
- Teacher check-in/check-out records and attendance history.
- Location coordinates are submitted and checked against configured institution coordinates in the teacher check-in workflow.
- Face detection/recognition is implemented in browser-side pages using `face-api.js` and model files loaded from the configured model source.
- The face verification page contains interactive liveness steps. This should not be treated as a guarantee against every spoofing or presentation attack.
- Barcode verification compares the submitted barcode value with the teacher's stored barcode token.

## User modules

| Module | Purpose |
|---|---|
| Admin | Manage users and academic records, configure the system and review attendance. |
| Teacher | Access assigned academic information, manage student attendance workflows and record teacher attendance. |
| Student records | Store and manage student profile and class-related information through the administrator/teacher workflows. |
| Attendance | Record, review and report student and teacher attendance. |
| Academic management | Manage classes, subjects, teacher-class-subject assignments and timetable information. |
| Verification | Support GPS/location, face/liveness and barcode verification workflows. |

> The supplied project archive contains administrator and teacher application areas. A separate student login/dashboard should only be documented as available if it is present and tested in the version you publish.

## Technology stack

| Technology | Use |
|---|---|
| PHP | Server-side application logic |
| MySQL | Relational database |
| HTML5 | Page structure |
| CSS3 | Styling and layout |
| JavaScript | Browser-side interactions and verification workflows |
| face-api.js | Browser-side face detection, landmarks and face recognition support |
| Apache / XAMPP | Local web server and PHP runtime |
| phpqrcode | QR-code generation library included in the project |

## Project structure

The main application is organized by role and feature. The exact folders may change as development continues.

```text
SmartAttend/
├── admin/                  # Administrator pages and management modules
│   ├── attendance/         # Attendance management, history and reports
│   ├── classes/            # Class management
│   ├── students/           # Student management and QR-related pages
│   ├── subjects/           # Subject management
│   ├── teachers/           # Teacher management and face registration
│   ├── timetable/          # Timetable management
│   └── settings/           # System and account settings
├── teacher/                # Teacher dashboard and attendance workflows
├── includes/               # Shared application layout/authentication files
├── config/                 # Database connection configuration
├── database/               # SQL files supplied with the project
├── assets/                 # CSS, JavaScript, images and other frontend assets
├── uploads/                # Runtime-uploaded files (do not publish real user data)
├── phpqrcode/              # QR-code library
├── login.php               # Login page
├── logout.php              # Logout handler
└── README.md
```

## Requirements

- Windows, Linux or macOS.
- XAMPP (or another compatible Apache, PHP and MySQL environment).
- PHP version compatible with the code in this repository.
- MySQL or MariaDB.
- A modern browser such as Google Chrome, Microsoft Edge or Mozilla Firefox.
- Webcam access for face-related workflows.
- Location permission and a supported device/browser for GPS-based workflows.
- Internet access may be required for the externally loaded `face-api.js` library and face model files, unless those dependencies are hosted locally.

## Local installation

### 1. Install and start XAMPP

1. Install XAMPP.
2. Open the XAMPP Control Panel.
3. Start **Apache** and **MySQL**.

### 2. Copy the project

1. Download or clone this repository.
2. Extract the project folder.
3. Copy the application folder into XAMPP's `htdocs` directory.
4. For example, if the folder is named `AS`, the local path will normally be:

   `C:\xampp\htdocs\AS`

### 3. Create and configure the database

1. Open phpMyAdmin at `http://localhost/phpmyadmin`.
2. Create the database using the database name expected by your local configuration.
3. Update `config/db.php` with your local MySQL host, username, password and database name.
4. Import a complete, verified database export before running the application.

See [Database setup and current limitations](#database-setup-and-current-limitations). Do not assume that the SQL files currently included in the repository are a complete installation database.

### 4. Open the application

After the database has been correctly configured, open:

`http://localhost/AS/`

The exact URL depends on the folder name you use under `htdocs`.

## Database setup and current limitations

The supplied archive contains a `database/` directory with these SQL files:

- `smartattend.sql`
- `attendance.sql`
- `07_notifications.sql`
- `08_holidays.sql`
- `09_activity_logs.sql`
- `10_sample_data.sql`

**Important verification finding:** In the supplied archive, `smartattend.sql`, `07_notifications.sql`, `08_holidays.sql`, `09_activity_logs.sql` and `10_sample_data.sql` are empty files. The non-empty `attendance.sql` creates/uses a database named `school_system`, while the supplied `config/db.php` connects to a database named `smartattend_db`. This mismatch must be resolved before a fresh installation can be expected to work.

Before publishing a usable installation:

1. Export the actual, complete schema from the working development database.
2. Remove personal information and real attendance records from the export; use fictional demo records if sample data is needed.
3. Ensure the database name and table/column definitions match the application queries and `config/db.php`.
4. Test importing the SQL file into a newly created empty database.
5. Test the main login, administrator pages, teacher pages, attendance workflows and reports using a clean installation.
6. Replace the incomplete SQL files with the verified export and document any required migration/import order.

Do not publish a database dump containing real student/teacher details, passwords, face descriptors, face images or other private data.

## Configuration

The supplied `config/db.php` currently uses a local MySQL connection with host `localhost`, username `root`, an empty password and database `smartattend_db`. These are local development defaults, not production credentials.

For a public repository:

- Do not commit production passwords, API keys or private configuration values.
- Keep machine-specific configuration out of version control.
- Provide a sanitized example configuration such as `config/db.example.php` with placeholder values.
- Make sure the application can load the developer's private local configuration without requiring it to be committed.
- Change the configured institution latitude/longitude to the correct test/deployment location; do not expose a private location unnecessarily.

## Running the application

Once Apache, MySQL, the database and configuration are set up:

1. Open the application URL in your browser.
2. Sign in with an administrator or teacher account created in your verified database.
3. Use the administrator area to configure academic records and user information.
4. Use the teacher area to access assigned classes and attendance workflows.
5. Grant browser camera/location permissions when testing face or GPS-related features.

No default username or password is documented here because a verified, safe demo account was not supplied. Create test accounts through the application's supported setup process or directly in a test database using the correct password-hashing method.

## Security and privacy notes

This application can process personal information and biometric-related data. Use synthetic data for public demonstrations.

- Never commit real face photographs, face descriptors, student records, teacher records, phone numbers, email addresses or attendance history.
- Never commit database passwords or production secrets.
- Do not expose uploaded files or backups containing personal information.
- Use HTTPS in a deployed environment, especially for camera and location-dependent browser features.
- Restrict access to administrator and teacher functions using appropriate authentication and authorization.
- Review upload validation, session handling, password hashing, SQL query handling and access controls before deployment.
- Obtain appropriate consent and follow applicable privacy/data-protection requirements before collecting or processing face/location data.
- GPS coordinates and browser-side liveness checks are not, by themselves, proof of a user's identity or physical presence.

## Known limitations and future improvements

Potential next steps for the project include:

- Complete and verify a clean database installation/export and migration process.
- Add a sanitized demo database with fictional records.
- Add automated tests for authentication, role permissions and attendance calculations.
- Improve audit logging and validation for sensitive actions.
- Review biometric and location verification against security and privacy requirements.
- Add deployment documentation for production hosting.
- Add screenshots or a short demo video using fictional data.
- Document supported PHP/MySQL versions and tested browser versions.

## Academic project information

- **Project:** Automated Attendance System (SmartAttend)
- **Programme:** Master of Computer Applications (MCA)
- **Semester:** III
- **Project:** Mini Project-II
- **Institute:** S. K. Patel Institute of Management & Computer Studies
- **University:** Kadi Sarva Vishwavidyalaya
- **Project guide:** Ms. Hina Patel
- **Group:** 52

## Contributing

This is an academic project. Suggestions, bug reports and improvements are welcome. Before submitting changes:

1. Describe the issue or improvement clearly.
2. Test the change locally.
3. Do not include private data, credentials or real biometric information in commits.
4. Include database changes or setup notes when a change affects the schema.

## License

No open-source license has been specified for this project. Unless a license is added, the project should not be assumed to be available for unrestricted reuse, modification or redistribution. Add a license only after confirming that all project contributors agree.
