![NVECTA logo; Formerly NotifyVisitors](https://i.ibb.co/MybKMHDm/NVECTA-000.jpg)

# NVECTA Flutter SDK

[![Static Badge](https://img.shields.io/badge/pub-1.6.6-blue?logo=flutter)](https://pub.dev/packages/flutter_notifyvisitors) ![Formerly](https://img.shields.io/badge/Formerly-NotifyVisitors-blue)

<br>

## 🚀 Quick Introduction

The NVECTA Flutter SDK helps you integrate powerful customer engagement and analytics features into your Flutter mobile applications. With NVECTA, you can track user activity, send personalized notifications, and improve user engagement through real-time insights and communication tools.

To learn more, visit our [website](https://www.nvecta.com/) and explore the [documentation](https://www.nvecta.com/docs/flutter-plugin-installation) for installation and setup guidance.

Ready to get started? [Sign up here](https://console.notifyvisitors.com/console/account/login) to create your account.

## 📦 Integrate NVECTA into Your Flutter App

#### Step1- To integrate the NVECTA Flutter SDK into your Flutter application, run the following command from your Flutter project's root directory:

```bash
flutter pub add flutter_notifyvisitors
```

This automatically adds the latest compatible version of `flutter_notifyvisitors` to your project's `pubspec.yaml`.

#### Step2- After adding the dependency, run the following command to install the package:

```bash
flutter pub get
```

#### Step3- To access NVECTA plugin methods, import the following package into your Dart file:

```dart
import 'package:flutter_notifyvisitors/flutter_notifyvisitors.dart';
```

<br>

## ⚙️ Configurations

### 📱 Android Setup

For Android-specific integration steps, please refer to our technical [Android](/docs/android-specific-integration.md) documentation.

### 🍎 iOS Setup

Starting with `flutter_notifyvisitors` 1.7.0, iOS supports Swift Package Manager (SwiftPM) and CocoaPods. Follow the setup for your project's dependency manager in the [iOS integration guide](/docs/ios-specific-integration.md).

<br>

## 📊 SDK Features & Guides

Explore the following guides to learn how to use key NVECTA SDK features in your Flutter application.

### 🎯 Tracking Screens

Track user screen interactions to better understand user app behavior and engagement within your application.

➡️ [View Screen Tracking Documentation](/docs/screen-tracking.md)

### 🔔 Push Notifications

Configure and send push notifications to re-engage users with real-time updates and personalized communication.

**!IMPORTANT**

> ![iOS](https://img.shields.io/badge/iOS-Specific-blue)
> Rich push notifications on iOS require proper Notification Service Extension configuration. Please refer to the [iOS technical](/docs/ios-push-integration.md) documentation to complete the setup correctly.
>
> ![Android](https://img.shields.io/badge/Android-Specific-green)
> To receive push notifications on Android 12+ devices, you must configure the runtime push notification permission prompt in your application. Please refer to the [Android technical](/docs/android-push-integration.md) documentation to complete the setup correctly.

### 🎯 Tracking Events

Track user interactions and custom events to better understand user behavior and engagement within your application.

➡️ [View Event Tracking Documentation](/docs/event-tracking-integration.md)

### 👤 Tracking Users

Identify users, manage user profiles, and associate user activity for personalized engagement and analytics.

➡️ [View User Tracking Documentation](/docs/user-tracking-integration.md)

### 💬 In-App Notifications

Display targeted in-app messages and campaigns to engage users while they are actively using the application.

➡️ [View In-App Notification Documentation](/docs/inapp-integration.md)

### 📥 Notification Center

Manage and display user notifications within a centralized in-app notification center experience.

➡️ [View Notification Center Documentation](/docs/notification-center-integration.md)

<br>

## 🎯 Sample Integration

The [demo application](/docs/running-sample-app-in-local.md) provides a practical implementation example to help you quickly integrate and test the NVECTA Flutter SDK.

<br>

## 🆕 Changelog

Refer to the NVECTA Flutter SDK [Change Log](CHANGELOG.md).

<br>

## ❓Questions

Need help? Contact the NVECTA support team directly from the NVECTA Dashboard for assistance with integration, configuration, or troubleshooting.
