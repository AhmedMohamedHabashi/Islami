# 🌙 Islami — Your Daily Islamic Companion

<p align="center">
  <img src="assets/images/islami_banner.jfif"
     alt="Islami App Banner"
     width="100%" />
</p>

<p align="center">
  <b>Your Islamic companion, anytime and anywhere.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.38.7-02569B?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3.10.7-0175C2?logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-success" />
  <img src="https://img.shields.io/badge/State%20Management-BLoC%20%2F%20Cubit-blueviolet" />
</p>

---

## 📖 About The Project

**Islami** is a modern Flutter mobile application designed to make Islamic daily practices easier and more accessible.

The application brings essential Islamic resources together in one place, providing users with an integrated experience for reading the Holy Quran, listening to recitations, exploring Hadith, remembering Allah through Azkar, and more.

Built with a focus on clean code, maintainability, scalability, and a user-friendly interface.

## ✨ Key Features

| Feature | Description |
|---|---|
| 📖 Smart Quran | Browse Surahs and Ayahs with an interactive reading experience. |
| 🎧 Quran Recitations | Listen to Quran recitations and explore reciters. |
| 🕌 Hadith | Explore Islamic Hadith content. |
| 🤲 Azkar | Access daily morning and evening remembrances. |
| 📿 Tasbeeh | Digital Tasbeeh counter. |
| 📻 Quran Radio | Listen to Quran radio. |
| 🕰️ Prayer Times | Get daily prayer timings. |
| 🌍 Localization | Arabic and English language support. |

## 🛠️ Tech Stack

Technologies and tools used to build the application:

- **Flutter & Dart:** Cross-platform mobile development.
- **BLoC / Cubit:** Predictable and scalable state management.
- **Clean Architecture:** Separation of concerns and maintainable code.
- **Dio:** REST API communication and network requests.
- **GetIt & Injectable:** Dependency injection.
- **GoRouter:** Declarative navigation and routing.
- **Equatable:** Simplified state comparison.
- **Flutter ScreenUtil:** Responsive UI implementation.
- **Flutter Localization (ARB):** Multi-language support.

## 🏗️ Architecture

The project follows **Clean Architecture** principles to separate responsibilities and improve maintainability.

The application is organized into three main layers:

```text
Presentation Layer
       |
       |  UI + BLoC / Cubit
       |
Domain Layer
       |
       |  Entities + Use Cases + Repositories
       |
Data Layer
       |
       |  Models + Data Sources + Repository Implementations
       |
Remote APIs / Local Data
```

### Project Structure

```text
lib/
├── config/
│   ├── di/
│   ├── localization/
│   └── routes/
│
├── core/
│   ├── themes/
│   ├── utils/
│   └── shared/
│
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

Each feature is structured around its presentation, domain, and data responsibilities.

## 🔌 API Integration

The application integrates with external APIs to provide dynamic Islamic content.

| API | Purpose |
|---|---|
| Quran Cloud API | Quran Surahs and Ayahs |
| Aladhan API | Prayer times |
| MP3 Quran | Quran recitations |
| Ana Al Muslim API | Islamic Azkar |

Network communication is handled using Dio, with a structured approach to data sources, repositories, and error handling.

## 📱 Application Screenshots

> Screenshots will be added here to demonstrate the application's UI and user experience.

<p align="center">
  <img src="assets/screenshots/home.png" width="250" />
  <img src="assets/screenshots/quran.png" width="250" />
  <img src="assets/screenshots/azkar.png" width="250" />
</p>

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or Physical Device

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/AhmedMohamedHabashi/Islami.git
```

**2. Navigate to the project directory**

```bash
cd Islami
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Generate localization files (if required)**

```bash
flutter gen-l10n
```

**5. Run the application**

```bash
flutter run
```

## 👨‍💻 Development Team

This project was developed collaboratively by a team of students at **Borg El Arab Technological University**.

| Team Member | Role |
|---|---|
| Ahmed Habashi | Flutter Developer |
| Osama Mohamed | Flutter Developer |
| Faris | Flutter Developer |
| Habiba Ali | Flutter Developer |
| Rowan Arafa | Flutter Developer |
| Ahmed Salah | Flutter Developer |
| Esraa Ghareeb | Flutter Developer |
| Esraa Abdel Fattah | Flutter Developer |
| Enas | Flutter Developer |


## 🎯 Project Goals

- Apply software engineering principles in a real-world mobile application.
- Build maintainable and scalable Flutter architecture.
- Practice collaborative development using Git and GitHub.
- Integrate REST APIs into a production-style mobile application.
- Deliver an accessible and user-friendly Islamic experience.

## 🤝 Contributing

Contributions, suggestions, and feedback are welcome.

If you find an issue or have an idea for improvement, feel free to open an issue or submit a pull request.

---

<p align="center">
  <b>Made with ❤️ and Flutter</b>
  <br/>
  May Allah accept this work and make it beneficial for everyone.
  <br/><br/>
  <b>اللهم تقبل منا</b>
</p>
