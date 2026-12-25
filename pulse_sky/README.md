# PULSE SKY 2.0

**ONE WORLD. EVERY CONNECTION.**

---

## 1. Project Overview & Vision

PULSE SKY 2.0 is a unified cross-platform mobile and web application built with Flutter and Firebase. Designed with a clean, modern interface—featuring selective Liquid Glass surfaces, unified design tokens, and responsive layouts—its vision is to bring fitness tracking, social networking, real-time communication, and an AI companion together in one connected ecosystem without bloat or fragmented accounts.

---

## 2. Core Ecosystem

All feature modules listed below are **planned** unless explicitly marked as completed in the [Current Development Status](#13-current-development-status) section:

* **Fitness** *(Planned)* — Run and activity tracking, GPS/pace metrics without fabricated data, customizable daily kilometer controls, and shareable workout cards.
* **Social Networking** *(Planned)* — User profiles, interactive stories, posts, and friend connections backed by a per-user Cloud Firestore data model.
* **Communication** *(Planned)* — Real-time 1-to-1 private direct messaging with keyboard/`SafeArea` handling, QR pairing, and push/in-app notifications.
* **AI Companion (BADMOSH)** *(Planned)* — A 3D Abyssinian-Bengal cat mascot and interactive coach featuring sport-specific outfits.
* **Admin Panel** *(Planned)* — Web-based administration and moderation interface for managing ecosystem content and account health.

---

## 3. Supported Platforms

* **Android** (Primary mobile target & APK builds)
* **iOS** (Planned cross-platform mobile target)
* **Web** (Planned browser target and Admin Panel)

---

## 4. Technology Stack

* **Framework:** Flutter (`>=3.38.0`)
* **Language:** Dart (`^3.10.0`)
* **State & Navigation:** `flutter_riverpod`, `go_router`, `dio`, `shared_preferences`
* **Backend & Cloud:** Firebase (`firebase_core`, `firebase_auth`, `cloud_firestore`)
* **Version Control & CI/CD:** GitHub & GitHub Actions

---

## 5. Project Setup Prerequisites

Before running or building the project locally or in GitHub Codespaces, ensure you have:

* Flutter SDK `>=3.38.0` and Dart `^3.10.0`
* Git installed and access to the repository
* Android SDK / Command-line Tools (required for local APK builds; handled automatically in GitHub Actions)
* A Firebase project configured for Android, iOS, and/or Web (for connecting live backend services)

---

## 6. Installation & Dependency Commands

Navigate into the `pulse_sky` directory (or run directly from the repo root if files are placed at the root) and install dependencies:

```bash
cd pulse_sky
flutter pub get
