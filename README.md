# Fruites — fruit & vegetable store

An Arabic-first (RTL) grocery shopping app built with Flutter: onboarding, Firebase
authentication, a home screen with offers and best sellers, a product catalogue with filter
and sort sheets, product details, cart and notifications.

## Screenshots

| Home | Products |
| --- | --- |
| <img src="screenshots/01-home.png" width="240"/> | <img src="screenshots/02-products.png" width="240"/> |

## Features

- Animated splash screen and a two-page onboarding flow.
- Authentication with Firebase: e-mail and password, Google sign-in, Facebook sign-in, forgot password, OTP and new-password screens.
- Home screen: greeting header, search field, offers carousel, best sellers and a product grid.
- Products screen with filter and sort bottom sheets.
- Product details screen with quantity counter and add-to-cart.
- Cart, notifications and profile screens.
- Full Arabic UI with RTL direction and a Cairo typeface, scaled with `flutter_screenutil`.

## Tech stack

- **Flutter / Dart** (Dart SDK ^3.9.2)
- **flutter_bloc** (Cubit) with **Clean Architecture** layers (`data` / `domain` / `presentation`)
- **get_it** for dependency injection, **dartz** for result types
- **Firebase Auth** and **Cloud Firestore**, **google_sign_in**, **flutter_facebook_auth**
- **flutter_screenutil** for responsive sizing, **carousel_slider**, **pinput**, **dots_indicator**, **svg_flutter**

## Getting started

```bash
flutter pub get
flutter run
```

The app needs its own Firebase project:

1. Create a Firebase project and register the Android/iOS apps.
2. Run `flutterfire configure` (or add `lib/firebase_options.dart`) and enable Email/Password,
   Google and Facebook sign-in in the Firebase console.
3. Put `google-services.json` in `android/app/`.

The catalogue screens use bundled data and images; sign-in and account flows need Firebase.

## Project structure

```
lib/
├── main.dart
├── root.dart                     # Bottom navigation shell
├── core/
│   ├── constants/                # App constants and font family
│   ├── errors/                   # Failure types
│   ├── helper_function/          # Shared widgets and helpers
│   ├── routes/                   # Named routes
│   ├── services/                 # get_it service locator
│   └── string/                   # Strings and asset paths
└── features/
    ├── splash/                   # Animated splash
    ├── onboard/                  # Onboarding pages
    ├── auth/                     # Login, signup, OTP, reset password (data/domain/presentation)
    ├── home/                     # Home view and widgets
    ├── products/                 # Product catalogue, filter/sort sheets, product details
    ├── cart/                     # Cart
    ├── notification/             # Notifications
    └── profile/                  # Profile
```
