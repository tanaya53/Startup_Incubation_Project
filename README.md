<h1 align="center">🚀 Startup Incubation Platform</h1>

<p align="center">
  A digital platform designed to support startup development by providing a centralized environment for managing startup ideas, innovation activities, and the incubation lifecycle.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-007396?style=flat-square&logo=java&logoColor=white" />
  <img src="https://img.shields.io/badge/React.js-61DAFB?style=flat-square&logo=react&logoColor=black" />
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" />
  <img src="https://img.shields.io/badge/Hibernate-59666C?style=flat-square&logo=hibernate&logoColor=white" />
  <img src="https://img.shields.io/badge/Spring%20Security-6DB33F?style=flat-square&logo=spring&logoColor=white" />
</p>

---

## 📸 Screenshots

<!-- Add 2-5 screenshots of your application here -->

<!-- Example:
![Dashboard](screenshots/dashboard.png)
![Startup Management](screenshots/startup-management.png)
![Idea Submission](screenshots/idea-submission.png)
-->

---

## ✨ Features

- **Startup Management** — manage startup-related information through a centralized platform
- **Idea Management** — submit and organize innovative startup ideas
- **Incubation Workflow** — support the different stages of startup development
- **User Management** — manage platform users and their respective roles
- **Role-Based Access Control** — provide different permissions based on user roles
- **Centralized Data Management** — maintain startup and incubation information in a structured database
- **Dashboard** — provide users with a centralized view of relevant startup activities
- **Secure Authentication** — protect application access using Spring Security and JWT

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React.js |
| Backend | Java, Spring Boot |
| Security | Spring Security, JWT |
| Database | PostgreSQL |
| ORM | Hibernate |
| API | REST APIs |

---

## 🏗️ Application Architecture

```text
                    ┌─────────────────────┐
                    │        User         │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │    React Frontend   │
                    │      Dashboard      │
                    └──────────┬──────────┘
                               │
                           REST APIs
                               │
                               ▼
                    ┌─────────────────────┐
                    │   Spring Boot API   │
                    │      Backend        │
                    └───────┬─────┬───────┘
                            │     │
                 ┌──────────┘     └──────────┐
                 ▼                           ▼
        ┌─────────────────┐        ┌─────────────────┐
        │ Spring Security │        │   PostgreSQL    │
        │      + JWT      │        │    Database     │
        └─────────────────┘        └─────────────────┘
