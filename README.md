# 🌙 Islami | Your Daily Islamic Companion

<p align="center">
  <img src="assets/images/islami_banner.jfif" alt="Islami App Banner" width="100%" />
</p>

<p align="center">
  <strong>Quran reading, recitation practice, prayer times, azkar, hadith and Quran radio in one Flutter app.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-2E8B57" alt="Architecture" />
  <img src="https://img.shields.io/badge/State%20Management-BLoC%20%2F%20Cubit-8A2BE2" alt="State Management" />
  <img src="https://img.shields.io/badge/Platform-Android-lightgrey" alt="Platform" />
</p>

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Application Preview](#-application-preview)
- [Features](#-features)
- [Smart Recitation](#-smart-recitation)
- [Technology Stack](#-technology-stack)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [APIs and Data Sources](#-apis-and-data-sources)
- [Getting Started](#-getting-started)
- [Scope and Limitations](#-scope-and-limitations)
- [Development Team](#-development-team)
- [Contributing](#-contributing)

---

## 📖 Overview

**Islami** is a Flutter app that puts daily Islamic practice in one place: a Quran library and reader, a recitation trainer with word-level feedback, prayer times with azan scheduling, azkar, hadith, a digital sebha and Quran radio.

It is a Clean Architecture codebase: BLoC/Cubit for state, `get_it` + `injectable` for dependency injection, `go_router` for navigation, and `Dio` for networking with one client per backend service. Recently read surahs, daily wird progress and onboarding state are stored on the device, and the interface runs in Arabic and English with RTL support.

Recitation practice is the part that goes beyond a typical Quran app. The app records what you recite and sends it to the project's own backend, where an ONNX speech model transcribes it and the server aligns the result against the expected ayah text word by word, so the user sees which words were correct, mispronounced or missing.

---

## 📱 Application Preview

<p align="center">
  <img src="assets/images/islami_hero_banner.png" alt="Islami screens: splash, home, prayer times, sebha and the recitation review report" width="100%" />
</p>

---

## ✨ Features

| Feature | Description |
|---|---|
| 📖 **Quran Library** | Browse the surah list, search it, and reopen recently read surahs from the home screen. |
| 📜 **Surah Reader** | Read a surah in one continuous view, with the basmala shown on its own line, omitted for At-Tawbah, and treated as ayah 1 in Al-Fatiha. |
| 🎙️ **Recitation Practice** | Record a passage and get word-level feedback plus an accuracy score and a review report. The backend evaluates Al-Fatiha (ayahs 1–7) only. |
| 🔁 **Read & Repeat** | Play the selected ayah range, record yourself, then confirm completion manually. Works with any surah and ayah range. |
| 📅 **Daily Wird** | Pick a daily portion (surah and ayah range), mark it complete, and follow a completion streak. Stored on the device. |
| 📚 **Hadith** | Read Imam An-Nawawi's forty hadith in a card carousel with a details page. |
| 🤲 **Azkar** | Browse azkar categories and read each category's azkar. |
| 📿 **Sebha** | A digital tasbeeh ring that advances through a list of azkar and tracks your progress. |
| 🕌 **Prayer Times** | Daily timings for the device location, with the next prayer, a countdown and the Hijri date. Falls back to a default location when location permission is denied. |
| 🔔 **Azan** | Schedules an exact alarm for each prayer and plays the azan in a foreground media service. |
| 📻 **Quran Radio** | Reciters and live Quran radio stations. |
| 🌍 **Localization** | Arabic and English interface (158 strings per language), runtime language switching and RTL layout. |
| ✨ **Onboarding** | Five onboarding pages with a language switch on first launch. |

---

## 🧠 Smart Recitation

```text
record (16 kHz mono PCM)  ->  stop on silence  ->  WAV
     ->  POST /api/v1/recitation/check  ->  ONNX model  ->  Arabic text
     ->  word alignment  ->  statuses, accuracy, alerts  ->  report screen
```

- **Capture.** The client records 16 kHz mono PCM with the `record` package, stops automatically when an RMS-based voice-activity detector sees sustained silence, and wraps the PCM chunks in a WAV container before upload.
- **Transport.** The audio is posted as multipart form data to the project's own FastAPI service, [`islami-ai-server`](https://github.com/AhmedMohamedHabashi/islami-ai-server), which exposes a single endpoint, `POST /api/v1/recitation/check`.
- **Inference.** The server runs a wav2vec2 acoustic model exported to ONNX and quantized to int8, with a 51-token Arabic character vocabulary and CTC decoding, on CPU through `onnxruntime`. If the model file is not present locally, it is fetched from Hugging Face on first start.
- **Comparison.** The recognized text is normalized (diacritics and letter variants) and aligned against the expected ayahs with an edit-distance pass, so each expected word comes back as correct, incorrect or missing.
- **Report.** The client maps that response into a `RecitationReport`: per-word status, accuracy percentage, a performance band, the flagged words with their corrections, and the recorded audio.

The expected text on the server is Surah Al-Fatiha, ayahs 1 to 7. Other surahs are not covered yet, which is why the app's AI mode is limited in practice to that range; see [Scope and Limitations](#-scope-and-limitations).

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| **Flutter / Dart** | Cross-platform UI and application logic. |
| **flutter_bloc** | State management with Cubits and `equatable` states. |
| **get_it + injectable** | Dependency injection with generated registration code. |
| **go_router** | Routing, including a `StatefulShellRoute` for the bottom navigation bar. |
| **Dio** | HTTP client, with one named instance per backend service. |
| **shared_preferences** | Local storage for recent surahs, daily wird progress and onboarding state. |
| **audioplayers** | Ayah audio, radio streams and azan playback. |
| **record** | Microphone capture for recitation practice. |
| **geolocator + geocoding** | Device location for prayer times. |
| **android_alarm_manager_plus** | Exact alarms for prayer times. |
| **flutter_foreground_task** | Foreground media service for azan playback. |
| **flutter_screenutil** | Responsive sizing. |
| **flutter_svg + shimmer** | Vector assets and loading placeholders. |
| **flutter_localizations + ARB** | Arabic and English localization with generated bindings. |
| **connectivity_plus** | Network state checks. |

---

## 🏗️ Architecture

Each feature carries its own three layers, so business rules stay independent of the UI and of any single API.

- **Presentation:** screens, widgets and Cubits, emitting loading, loaded and error states.
- **Domain:** entities, repository contracts and use cases, with no Flutter or network code.
- **Data:** models, remote and local data sources, and repository implementations that map responses into domain entities.

Dependencies point inward: the UI and the Cubits call domain use cases, and the data layer implements the domain's repository contracts, so the presentation layer never touches an API or a database directly.

Supporting patterns:

- **Dependency injection.** `RegisterModule` provides one named `Dio` per service (`prayerDio`, `azkarDio`, `smartQuranDio`, `hadithDio`, `radioDio`, `recitationDio`); `injectable` generates the rest.
- **Errors.** `DioFactory` applies timeouts and a logging interceptor; `DioExceptionHandler` turns transport errors into typed exceptions, and repositories map them into `Failure` objects the UI localizes.
- **Routing.** Routes live in `AppRouter`; the five main tabs (Quran, Hadith, Sebha, Radio, Prayer Times) sit in a `StatefulShellRoute` so each keeps its own stack.
- **Design system.** Centralized colors, text styles and fonts (`JannaLT` for Arabic, `Poppins` for Latin text), with `ScreenUtil` sizing and ARB-based localization.

---

## 📂 Project Structure

```text
lib/
├── main.dart                  # entry point, DI init, foreground task setup
├── app.dart                   # MaterialApp.router, locale and text direction
├── config/
│   ├── di/                    # GetIt + injectable registration
│   ├── localization/          # ARB files, generated bindings, locale cubit
│   └── routes/                # go_router configuration and route names
├── core/
│   ├── api/                   # base URLs, Dio factory, interceptors, network info
│   ├── constants/             # assets, icons, keys, shared strings
│   ├── errors/                # exceptions, failures, Dio error mapping
│   ├── services/              # location, audio interruption, voice activity, azan service
│   ├── shared/                # reusable widgets, animations, app bar, states
│   ├── themes/                # colors, text styles, fonts, theme
│   └── utils/                 # responsive sizing, formatters, helpers
└── features/
    ├── onboarding/            # splash, onboarding pages, language switch
    ├── home/                  # surah library, search, recently read
    ├── surah_details/         # continuous surah reader
    ├── smart_quran/           # surah selection, recitation, review report
    ├── daily_wird/            # daily portion and streak
    ├── hadith/                # An-Nawawi's forty hadith
    ├── azkar/                 # azkar categories and details
    ├── sebha/                 # digital tasbeeh
    ├── time/                  # prayer times, azan scheduling, azkar of the day
    └── radio/                 # reciters and radio stations
```

---

## 🔌 APIs and Data Sources

| Service | Base URL | Used for |
|---|---|---|
| **Al Quran Cloud** | `https://api.alquran.cloud/v1/` | Surah list, ayah text, per-ayah audio (`ar.alafasy`). |
| **Aladhan** | `https://api.aladhan.com/v1/` | Prayer timings and Hijri date by coordinates. |
| **MP3Quran** | `https://www.mp3quran.net/api/v3/` | Reciters and Quran radio stations. |
| **Ana Al Muslim** | `https://www.anaalmuslim.com/api/` | Azkar items and categories. |
| **Hadith API** (fawazahmed0, via jsDelivr) | `https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/` | An-Nawawi's forty hadith (`ara-nawawi`). |
| **Islami Recitation API** (own backend) | configured per machine | Recitation evaluation. |

Base URLs are defined in `lib/core/api/api_constants.dart`, endpoint paths in `lib/core/api/endpoints.dart`.

---

## 🚀 Getting Started

### Prerequisites

- A Flutter SDK that satisfies the Dart constraint pinned in `pubspec.yaml` (`sdk: ^3.10.7`)
- Android Studio or VS Code with the Flutter plugin
- An Android emulator or a physical Android device

### Setup

```bash
git clone https://github.com/AhmedMohamedHabashi/Islami.git
cd Islami
flutter pub get
flutter gen-l10n
flutter run
```

The generated localization and dependency-injection files are committed, so `flutter gen-l10n` and `dart run build_runner build --delete-conflicting-outputs` are only needed after changing the ARB files or the `injectable` annotations.

### Recitation backend

Recitation practice needs its own service, which runs separately from the app:

```bash
git clone https://github.com/AhmedMohamedHabashi/islami-ai-server.git
cd islami-ai-server

python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

Then set the backend address in `lib/core/api/api_constants.dart`:

```dart
static const String recitationBaseUrl = 'http://<your-server-host>:8000/';
```

Use the host machine's LAN address for a physical device, and `http://10.0.2.2:8000/` for the Android emulator. The phone and the server have to be on the same network. The first start downloads the model weights, so it needs internet access once.

---

## 📌 Scope and Limitations

- **Android is the target.** Azan scheduling and playback rely on Android-only plugins; the iOS, macOS, web and Linux folders are the standard Flutter scaffolding, and those platform-specific features are not implemented there.
- **Recitation evaluation covers Surah Al-Fatiha (ayahs 1–7).** The server holds that surah's expected text, and the UI does not yet restrict the AI mode to it, so selecting another surah is not a supported path.
- **The recitation backend is a local service.** The app ships with a placeholder address that has to point at the machine running `islami-ai-server`; every other feature works without it.
- **Local data only.** Recent surahs and daily wird progress live on the device; there are no accounts or sync.
- **Light theme only.**
- **Test coverage is a placeholder widget test.** Automated tests for the Cubits and repositories are the next step.

---

## 👨‍💻 Development Team

Built by a team of students at **Borg El Arab Technological University** as an academic project.

| # | Team Member |
|---|---|
| 01 | Ahmed Mohamed Habashi |
| 02 | Osama Mohamed Ibrahim |
| 03 | Fares Essam Khamis |
| 04 | Ahmed Salah Mohamed |
| 05 | Habiba Ali Mohamed |
| 06 | Rowan Arafa Saleh |
| 07 | Esraa Gharib Mohamed |
| 08 | Esraa Abd El-Fatah Mohamed |
| 09 | Enas Mohammed Ali |

---

## 🤝 Contributing

Suggestions and feedback are welcome. If you find a bug or have an improvement in mind, open an issue or submit a pull request.

---

<p align="center">
  <strong>May Allah accept this work and make it beneficial for everyone.</strong>
  <br /><br />
  <strong>اللهم تقبل منا واجعله عملاً نافعاً</strong>
</p>

<p align="center">
  <sub>Islami | Your Daily Islamic Companion</sub>
</p>
