# 🚀 Floward Mobile Engineering Task Solution

Welcome to the **[Mobile Engineering Task.docx](Mobile%20Engineering%20Task.docx)** repository! 🌸

This is a Flutter application built with the **Flutter Bloc** pattern for robust state management and a clean, modular architecture.

## 🎉 App Demo 🎉
![AppDemo.gif](AppDemo.gif)

---

## ✨ Features

- 🟣 **Splash Screen:** Displays the app logo on launch.
- 🧭 **Navigation Bar:** Seamlessly navigate between different screens.
- 🌦️ **Home Screen:** Search for a city and view real-time weather information.
- 👤 **Profile Screen:** View user information in a clean layout.

---

## 🗂️ Project Structure

We used the **BLoC Architecture** for its simplicity and modularity. The main folders are:

- `core` : Core logic and utilities of the app ⚙️
- `features` : Main features and modules of the app 🧩
- `widgets` : Common reusable widgets across the app 🧱
- `gen` : Auto-generated files ⚡

---

## 🏗️ Feature Structure (e.g., `home`)

Each feature typically contains:

- `view` : The main UI/view of the feature 🖼️
- `widgets` : Private, feature-specific widgets for internal use 🧩
- `states` : State definitions for the feature 🔄
- `cubit` : Business logic and state management for the feature 🧠

---

## 🧭 Navigation

- Uses **Flutter Navigator V1** with enhanced middleware via `RouteUtils` for smooth and flexible navigation.

---

## 🗃️ State Management

- Powered by **Flutter Bloc** for predictable and scalable state handling.

---

## 🌐 HTTP Client

- Uses **Dio** for HTTP requests, enhanced with custom middleware (`NetworkUtils`) for logging and exception handling.
- **How API Calls Work:**
  1. `NetworkUtils` handles all HTTP requests, responses, and logging.
  2. The **Datasource** layer manages API calls and returns responses.
  3. The **Cubit** layer interacts with the Datasource and updates states based on responses.

---

## 🧩 SwiftUI Integration (iOS)

This app embeds a native SwiftUI ProfileView inside Flutter for a seamless iOS experience. Here’s how it works:

---

### 🚦 How It Works

1. **SwiftUI ProfileView**
   - Built in `ios/Runner/ProfileView/ProfileView.swift`.
   - Exposed to Flutter via a platform view factory and handler.

2. **Flutter Profile Screen**
   - Uses `UiKitView` in `lib/features/profile/view.dart` to display the SwiftUI view.
   - Communicates with Swift using a `MethodChannel` (`lib/features/profile/method_channel_handler.dart`).

3. **Data Exchange**
   - **Flutter → SwiftUI:** Sends user data (name, email, image) to SwiftUI via the method channel.
   - **SwiftUI → Flutter:** Sends events (e.g., user updates) back to Flutter using the same channel.

---

### 🔄 Flow Overview

```
Flutter (UiKitView + MethodChannel)
   ⇄
iOS Platform View (ProfileViewPlatformView)
   ⇄
SwiftUI (ProfileView)
```

---

This lets you use advanced native SwiftUI UIs inside your Flutter app, with two-way data sync.