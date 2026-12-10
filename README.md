<p align="center">
 <img src="assets/images/readme-banner.png" alt="DeptOrg - BSU-TNEU CICS" width="100%" />
</p>

<h1 align="center">DeptOrg</h1>

<p align="center">
A centralized platform that connects CICS students with their department organizations, announcements, and activities.
</p>

<p align="center">
 <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
 <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
 <img src="https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white" alt="Supabase" />
 <img src="https://img.shields.io/badge/Platform-Android-brightgreen?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
</p>

---

## 📑 Table of Contents

- [About the Project](#about-the-project)
- [Project Goals](#project-goals)
- [Features](#features)
- [Supported Organizations](#supported-organizations)
- [Application Screenshots](#application-screenshots)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [How to Use](#how-to-use)
- [Development Commands](#development-commands)
- [Security and Privacy](#security-and-privacy)
- [Contributors](#contributors)

---

<a id="about-the-project"></a>
## 📖 About the Project

**DeptOrg** is a mobile application developed for the **College of Informatics and Computing Studies (CICS), Batangas State University – The National Engineering University (BSU-TNEU)**.

The application provides students with a convenient way to stay updated on department organizations, announcements, and activities.

Instead of checking different platforms to find organization updates, students can access important information in one place.

The portal also provides organization officers with tools to share announcements, manage organization information, and monitor student engagement.

<a id="project-goals"></a>
## 🎯 Project Goals

The project aims to:

- **Improve Communication** – Make it easier for organizations to share important announcements with students.
- **Keep Students Informed** – Provide one place where students can discover organization updates and activities.
- **Organize Activities** – Help students keep track of announcements and tasks.
- **Support Organization Officers** – Provide tools for managing posts and organization information.
- **Strengthen Student Engagement** – Encourage students to stay connected with their department organizations.

<a id="features"></a>
## ✨ Features

The portal provides different tools for students and organization officers.

### 🎓 Student Features

| Feature                | Description                                                      |
| ---------------------- | ---------------------------------------------------------------- |
| Campus Feed            | View announcements and updates from department organizations.    |
| Organization Directory | Explore organizations available to your academic program.        |
| Announcement Details   | Read more information about posted announcements and activities. |
| Personal Checklist     | Keep track of activities or announcements marked as done.        |
| Student Profile        | Access your account and student information.                     |

### 👨‍💼 Organization Officer Features

| Feature               | Description                                              |
| --------------------- | -------------------------------------------------------- |
| Officer Dashboard     | Access organization management features and information. |
| Post Management       | Create, edit, and archive organization announcements.    |
| Organization Profile  | Update organization information.                         |
| Student Directory     | View the student directory.                              |
| Engagement Statistics | View summaries of student task completion.               |

<a id="supported-organizations"></a>
## 🏢 Supported Organizations

The portal currently supports the following organizations:

| Organization                       | Abbreviation |
| ---------------------------------- | ------------ |
| Junior Philippine Computer Society | JPCS         |
| ACCESS                             | ACCESS       |
| Information Technology Society     | INTESS       |
| CICS Student Council               | CICS SC      |

<a id="application-screenshots"></a>
## 🖼️ Application Screenshots

Explore the main features and interfaces of DeptOrg.

<p align="center">
  **1. Login / Sign Up**
  <br/>
  <img src="assets/images/login-signup.png" width="85%" alt="Login and Sign Up Screen" />
  <br/>
  <i>Users can create an account or sign in to access the portal.</i>
</p>

<p align="center">
  **2. Student Discover**
  <br/>
  <img src="assets/images/student-discover.png" width="85%" alt="Student Discover Screen" />
  <br/>
  <i>Students can explore announcements and updates from department organizations.</i>
</p>

<p align="center">
  **3. Organization Profile**
  <br/>
  <img src="assets/images/organization-profile.png" width="85%" alt="Organization Profile Screen" />
  <br/>
  <i>Students can view information about the available department organizations.</i>
</p>

<p align="center">
  **4. Task**
  <br/>
  <img src="assets/images/task.png" width="85%" alt="Task Screen" />
  <br/>
  <i>Students can keep track of their activities and completed tasks.</i>
</p>

<a id="technology-stack"></a>
## 🛠️ Technology Stack

The following technologies are used to develop and operate the application.

| Technology              | Purpose                                                                     |
| ----------------------- | --------------------------------------------------------------------------- |
| Flutter                 | Builds the mobile application and its interface.                            |
| Dart                    | Programming language used to develop the application.                       |
| Supabase Authentication | Handles user registration and sign-in.                                      |
| Supabase Database       | Stores student information, announcements, tasks, and organization details. |
| Supabase Realtime       | Helps display updates when information changes.                             |
| Google Fonts            | Provides the fonts used in the application.                                 |

<a id="project-structure"></a>
## 📂 Project Structure

The project files are organized into folders based on their responsibilities.

```text

dept-org-portal/
│
├── android/
├── ios/
├── macos/
├── web/
├── windows/
│
├── assets/
│   └── images/
│       ├── access_logo.png
│       ├── cics_logo.png
│       ├── cics_sc_logo.png
│       ├── intess_logo.png
│       ├── jpcs_logo.png
│       └── readme-banner.png
│
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── campus_post.dart
│   ├── screens/
│   ├── services/
│   │   └── portal_repository.dart
│   └── widgets/
│
├── test/
│   └── widget_test.dart
│
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md

```

**What do these folders contain?**

- `assets/` – Images and other resources used in the application.
- `lib/` – Main application code.
- `models/` – Defines the information used by the application.
- `screens/` – Contains the different application pages.
- `services/` – Handles database communication and other application operations.
- `widgets/` – Contains reusable parts of the application interface.
- `test/` – Contains automated tests.
- `pubspec.yaml` – Lists the packages and dependencies needed by the project.

<a id="getting-started"></a>
## 🚀 Getting Started

Follow these instructions if you want to run the application on your own computer.

### Requirements

Before running the project, make sure you have:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) or [Visual Studio Code](https://code.visualstudio.com/)
- A configured [Supabase](https://supabase.com/) project
- An Android emulator or compatible device

### 1. Clone the Repository

Open your terminal and download the project:

```bash
git clone https://github.com/yeloooooooooooooo/dept-org-portal.git
```

### 2. Open the Project Folder

```bash
cd dept-org-portal
```

### 3. Install Dependencies

Download the packages required by the application:

```bash
flutter pub get
```

### 4. Configure Supabase

DeptOrg uses Supabase for authentication and database management.

To connect the application to the existing Supabase project, configure the following credentials:

- Supabase Project URL
- Supabase Publishable Key

Ask the project maintainer for the required credentials.

### 5. Run the Application

Connect an Android device or start an emulator, then execute:

```bash
flutter run
```

The application should now launch on your selected device.

<a id="how-to-use"></a>
## 📱 How to Use

### For Students

1. Open DeptOrg.
2. Create a student account or sign in.
3. Visit the Discover page to view announcements.
4. Browse the organizations available to your program.
5. Open announcements to read their details.
6. Use the checklist to keep track of activities marked as done.

### For Organization Officers

1. Sign in using an authorized officer account.
2. Access the officer features.
3. Create announcements for students.
4. Edit or archive existing posts.
5. Update organization information.
6. View the student directory and engagement statistics.

<a id="development-commands"></a>
## 💻 Development Commands

These commands are useful when working on the application.

| Command             | Description                             |
| ------------------- | --------------------------------------- |
| `flutter pub get`   | Downloads the required packages.        |
| `flutter run`       | Runs the application.                   |
| `flutter analyze`   | Checks the code for possible issues.    |
| `flutter test`      | Runs automated tests.                   |
| `dart format lib`   | Formats the Dart code.                  |
| `flutter build apk` | Builds an Android installation package. |

<a id="security-and-privacy"></a>
## 🔐 Security and Privacy

The application uses Supabase Authentication and database security policies to help protect user information.

Some important security practices include:

- Only authorized officers should access officer-specific features.
- Database permissions should prevent unauthorized access to user information.
- Private credentials should not be included in the source code.
- Authentication and database security policies should be properly configured.

<a id="contributors"></a>
## 👥 Contributors

This project was developed by the following team:

| Name                | GitHub Account                                            |
| ------------------- | --------------------------------------------------------- |
| Gian Louie Baes     | [HaiseSasaki23](https://github.com/HaiseSasaki23)         |
| Carl John Cueto     | [Cjaizee](https://github.com/Cjaizee)                     |
| Nicko Bryan Davalos | [bercadets](https://github.com/bercadets)                 |
| Jmar Oliver         | [yeloooooooooooooo](https://github.com/yeloooooooooooooo) |

---

<p align="center">
<b>DeptOrg</b>
<br/>
<sub>Developed as a project for Application Development</sub>
</p>