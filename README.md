
# 🌙 Islami | Your Daily Islamic Companion

<p align="center">
  <img src="assets/images/islami_banner.jfif" alt="Islami App Banner" width="100%" />
</p>

<p align="center">
  <strong>A Complete Islamic Companion for Your Daily Journey</strong>
  <br />
  Bringing essential Islamic resources together in one seamless mobile experience.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.38.7-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.10.7-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-2E8B57" alt="Architecture" />
  <img src="https://img.shields.io/badge/State%20Management-BLoC%20%2F%20Cubit-8A2BE2" alt="State Management" />
</p>

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Application Preview](#-application-preview)
- [Features](#-features)
- [Technology Stack](#-technology-stack)
- [Architecture](#-architecture)
- [API Integration](#-api-integration)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Development Team](#-development-team)
- [Project Objectives](#-project-objectives)
- [Contributing](#-contributing)

---

## 📖 Overview

**Islami** is a modern cross-platform mobile application developed using Flutter and Dart, designed to provide users with an integrated Islamic experience.

The application brings together essential daily Islamic practices and resources, allowing users to access the Holy Quran, listen to recitations, explore Hadith, read daily Azkar, track prayer times, and benefit from other Islamic features through a unified and intuitive interface.

### Our Vision

To create a reliable, accessible, and user-friendly Islamic companion that helps users stay connected with their daily religious practices.

---

## 📱 Application Preview

<p align="center">
  <img src="assets/screenshots/islami_hero_banner.png" alt="Islami Application Screenshots Showcase" width="100%" />
</p>

<p align="center">
  <img src="assets/images/islami_hero_banner.png" alt="Islami Application Screenshots Showcase" width="100%" />
</p>

---

## ✨ Features

| Feature | Description |
|---|---|
| 📖 **Smart Quran** | Browse Surahs and Ayahs through an interactive Quran reading experience. |
| 🎧 **Quran Recitations** | Explore Quran reciters and listen to Quran audio. |
| 🕌 **Hadith** | Access Islamic Hadith content. |
| 🤲 **Daily Azkar** | Read morning and evening remembrances. |
| 📿 **Digital Tasbeeh** | Keep track of your daily Tasbeeh. |
| 📻 **Quran Radio** | Listen to Quran radio broadcasts. |
| 🕰️ **Prayer Times** | Access daily prayer schedules. |
| 🌍 **Localization** | Switch between Arabic and English. |

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| **Flutter** | Cross-platform mobile application development. |
| **Dart** | Primary programming language. |
| **flutter_bloc** | State management using BLoC and Cubit. |
| **Dio** | HTTP client for REST API communication. |
| **GetIt** | Dependency injection and service location. |
| **Injectable** | Automated dependency registration. |
| **GoRouter** | Application navigation and routing. |
| **Equatable** | Value equality and state comparison. |
| **Flutter ScreenUtil** | Responsive UI adaptation. |
| **ARB Localization** | Arabic and English localization. |

---

## 🏗️ Architecture

Islami follows **Clean Architecture** principles to maintain separation of concerns, improve testability, and support future development.

### 1. Presentation Layer
- Flutter UI components and screens.
- BLoC / Cubit for state management.
- Handling user interactions.
- Displaying loading, success, and error states.

### 2. Domain Layer
- Entities.
- Use Cases.
- Repository Contracts.

### 3. Data Layer
- Data Models.
- Remote Data Sources.
- Repository Implementations.
- API communication and data mapping.

### Architecture Flow

```text
        Presentation Layer
       (UI + BLoC / Cubit)
                |
                v
          Domain Layer
    (Entities + Use Cases)
                |
                v
           Data Layer
 (Repositories + Data Sources)
                |
                v
       External Data Sources
          (REST APIs)
```

This structure helps keep business logic independent of UI implementation and external data sources.

---

## 🔌 API Integration

The application integrates with external services to retrieve dynamic Islamic content.

| API / Service | Integration Purpose |
|---|---|
| **Quran Cloud API** | Retrieve Quran Surahs and Ayahs. |
| **Aladhan API** | Retrieve daily prayer timings. |
| **MP3 Quran** | Access Quran recitations. |
| **Ana Al Muslim API** | Retrieve Islamic Azkar. |

### Network Management

API communication is implemented using **Dio**, with dedicated data sources and repository abstractions to organize network operations and handle application data consistently.

---

## 📂 Project Structure

The project follows a feature-oriented organization with shared configuration and core utilities.

```text
lib/
├── config/
│   ├── di/
│   ├── localization/
│   └── routes/
├── core/
│   ├── themes/
│   ├── utils/
│   └── shared/
└── features/
    ├── home/
    ├── smart_quran/
    ├── recitation/
    ├── hadith/
    ├── azkar/
    ├── tasbeeh/
    ├── prayer_times/
    └── quran_radio/
```

---

## 🚀 Installation

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android Emulator or a physical Android device

### Setup Instructions

**1. Clone the repository**

```bash
git clone https://github.com/AhmedMohamedHabashi/Islami.git
```

**2. Navigate to the project directory**

```bash
cd Islami
```

**3. Install project dependencies**

```bash
flutter pub get
```

**4. Generate localization files**

```bash
flutter gen-l10n
```

**5. Run the application**

```bash
flutter run
```

---

## 👨‍💻 Development Team

Islami was developed collaboratively by a team of students at **Borg El Arab Technological University** as an academic software engineering project.

| # | Team Member | Contribution |
|---|---|---|
| 01 | Ahmed Habashi | Flutter Developer |
| 02 | Osama Mohamed | Flutter Developer |
| 03 | Faris | Flutter Developer |
| 04 | Habiba Ali | Flutter Developer |
| 05 | Rowan Arafa | Flutter Developer |
| 06 | Ahmed Salah | Flutter Developer |
| 07 | Esraa Ghareeb | Flutter Developer |
| 08 | Esraa Abdel Fattah | Flutter Developer |
| 09 | Enas | Flutter Developer |

---

## 🎯 Project Objectives

- Apply software engineering principles to a practical mobile application.
- Implement Clean Architecture and structured state management.
- Develop reusable and maintainable Flutter components.
- Integrate external REST APIs into a mobile application.
- Practice collaborative software development using Git and GitHub.
- Build an accessible and responsive user experience.
- Improve teamwork, problem-solving, and development skills.

---

## 🤝 Contributing

We welcome suggestions, feedback, and ideas that can help improve the project.

If you identify an issue or have an improvement in mind, feel free to open an Issue or submit a Pull Request.

---

## ❤️ Acknowledgments

Developed with dedication, teamwork, and Flutter.

<p align="center">
  <strong>May Allah accept this work and make it beneficial for everyone.</strong>
  <br /><br />
  <strong>اللهم تقبل منا واجعله عملاً نافعاً</strong>
</p>

<p align="center">
  <sub>Islami — Your Daily Islamic Companion</sub>
</p>
