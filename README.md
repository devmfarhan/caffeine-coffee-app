
# ☕ Caffeiné Co.

### A Flutter Coffee Shop Application

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Integrated-orange.svg)](https://firebase.google.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 📱 About The App

**Caffeiné Co.** is a feature-complete coffee shop app built with Flutter. It allows users to browse coffee products, add items to cart, save favorites, and manage their profile.

**Built for:** Flutter Developer Internship (Weeks 4-6)

---

## ✨ Key Features

| Feature | Description |
|---------|-------------|
| 🔐 **Authentication** | Login/Signup with Firebase |
| 🛒 **Shopping Cart** | Add, remove, update quantities |
| ❤️ **Favorites** | Save your preferred items |
| 👤 **User Profile** | Manage personal information |
| 🔔 **Notifications** | Push notifications via FCM |
| 🌐 **API Integration** | Fetch data from REST API |
| 💫 **Animations** | Smooth transitions & effects |

---

## 🛠️ Tech Stack

```
Flutter 3.0+          → UI Framework
Firebase Auth         → User Authentication
Cloud Firestore       → Database
Provider 6            → State Management
HTTP Package          → API Calls
Google Fonts          → Custom Typography
Cached Network Image  → Image Optimization
```

---

## 📂 Project Structure

```
lib/
├── core/          # Constants & Theme
├── models/        # Data models
├── providers/     # State management
├── screens/       # All UI screens
├── services/      # API & Firebase
├── utils/         # Helper functions
└── widgets/       # Reusable components
```

---

## 🚀 Quick Start

### 1. Clone & Install
```bash
git clone https://github.com/yourusername/caffeine_co.git
cd caffeine_co
flutter pub get
```

### 2. Setup Firebase
```bash
flutterfire configure
```

### 3. Enable Services in Firebase Console
- Authentication → Email/Password
- Firestore Database → Create database

### 4. Run App
```bash
flutter run
```

---

## 📱 App Screens

1. **Splash Screen** → Animated logo
2. **Onboarding** → Welcome introduction
3. **Login/Signup** → Authentication
4. **Home** → Browse products
5. **Details** → Product information
6. **Cart** → Manage orders
7. **Favorites** → Saved items
8. **Profile** → User account

---

## 📋 Internship Requirements

| Week | Requirements | Status |
|------|--------------|--------|
| **Week 4** | HTTP Requests + JSON Parsing | ✅ |
| | User Profile with API | ✅ |
| | Error Handling + Loading States | ✅ |
| **Week 5** | Firebase Setup | ✅ |
| | Login + Signup Screens | ✅ |
| | Firestore User Storage | ✅ |
| **Week 6** | Provider State Management | ✅ |
| | Cart Operations (CRUD) | ✅ |
| | Animations + UI Polish | ✅ |
| **Bonus** | Push Notifications (FCM) | ✅ |

---

## 🔧 Common Issues & Fixes

| Problem | Solution |
|---------|----------|
| Firebase not working | Run `flutterfire configure` again |
| Build errors | Run `flutter clean && flutter pub get` |
| Images not loading | Check internet permission |
| Provider errors | Wrap app with `MultiProvider` |

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Firebase
  firebase_core: ^3.1.0
  firebase_auth: ^5.1.0
  cloud_firestore: ^5.0.1
  firebase_messaging: ^15.0.1
  
  # State & Networking
  provider: ^6.1.2
  http: ^1.2.1
  
  # UI
  google_fonts: ^6.2.1
  cached_network_image: ^3.3.1
  shimmer: ^3.0.0
```

---

## 🎯 What I Learned

- ✅ Firebase integration (Auth, Firestore, FCM)
- ✅ REST API consumption
- ✅ Provider for state management
- ✅ Custom animations & transitions
- ✅ Professional project structure
- ✅ Error handling & loading states

---

## 📝 Future Improvements

- [ ] Payment integration
- [ ] Order tracking
- [ ] Dark mode
- [ ] Offline support
- [ ] Multiple languages

---

## 👨‍💻 Author

**Muhammad Farhan**  
*DevelopersHub Corporation© Intern*

---

## 📄 License

This project is for educational purposes as part of the Flutter Developer Internship.

---

<div align="center">


**Made with ☕ & Flutter**

</div>

