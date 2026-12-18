<h1 align="center">📚 Bookia App </h1>

<p align="center">
  A Flutter mobile app for an online bookstore with a complete shopping experience,
  clean architecture, responsive layouts, and reusable components.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-blue" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green" />
</p>

---

## ✨ Features

- 🔐 Authentication (Login / Register) with real-time error messages
- 🔑 Forgot password flow with OTP verification
- 🏠 Home with auto-scrolling banner sliders and best-seller books
- 🔎 Book search
- 📖 Book details with add to cart and wishlist
- ❤️ Wishlist (add / remove)
- 🛒 Cart with quantity controls
- 💳 Checkout and order confirmation
- 👤 Profile
- 🌍 Arabic & English support

---

## 📸 Screenshots

### Onboarding & Auth
<table>
  <tr>
    <td align="center"><b>Splash</b></td>
    <td align="center"><b>Welcome</b></td>
    <td align="center"><b>Login</b></td>
    <td align="center"><b>Register</b></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/8d5c728c-d08c-48e8-b14d-ffbda2644683" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/1f2f45f1-06dc-49cf-a6b6-a7e289d2db05" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/a2c6b109-4a74-4f3a-9813-cc918317ca1e" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/971cb262-c9d9-4d70-87c6-bcf525c1b383" width="180"></td>
  </tr>
</table>

### Forgot Password
<table>
  <tr>
    <td align="center"><b>Forgot Password</b></td>
    <td align="center"><b>OTP Verification</b></td>
    <td align="center"><b>New Password</b></td>
    <td align="center"><b>Password Changed</b></td>
  </tr>
  <tr>
    <td><img src="assets/images/screens/forget_password.png" width="180"></td>
    <td><img src="assets/images/screens/otp_verification_screen.png" width="180"></td>
    <td><img src="assets/images/screens/create_new_password.png" width="180"></td>
    <td><img src="assets/images/screens/password_changed.png" width="180"></td>
  </tr>
</table>

### Home & Search
<table>
  <tr>
    <td align="center"><b>Home</b></td>
    <td align="center"><b>Search</b></td>
    <td align="center"><b>Search Results</b></td>
    <td align="center"><b>Details</b></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/6509c17e-9295-4dc9-aa8c-430eeb43cae1" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/dc59e4bf-59db-4d47-85b3-9506580adec2" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/1f40d7aa-7cd9-4db3-a652-6e3efd3df7f2" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/d9219f20-1b42-45cf-a18b-2f042291365f" width="180"></td>
  </tr>
</table>

### Wishlist & Shopping
<table>
  <tr>
    <td align="center"><b>Wishlist</b></td>
    <td align="center"><b>Cart</b></td>
    <td align="center"><b>Checkout</b></td>
    <td align="center"><b>Order Success</b></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/3f4ab153-a734-4540-911f-7479fc4d0e97" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/41c2699d-b240-45a7-ae29-eec47b394c59" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/d0e7822b-e619-4e66-98cb-4df162c56d1c" width="180"></td>
    <td><img src="https://github.com/user-attachments/assets/6f1f4975-91d0-4bf3-8b7b-18daa4ce4113" width="180"></td>
  </tr>
</table>

### Profile
<table>
  <tr>
    <td align="center"><b>Profile</b></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/4bda6d91-79df-47f8-9ce0-168e6e81add5" width="180"></td>
  </tr>
</table>

---

## 🛠️ Tech Stack

| Category | Package |
|---|---|
| Framework | Flutter & Dart |
| State management | `flutter_bloc` (Cubit) |
| Networking | `dio` |
| Localization | `easy_localization` |
| Responsive UI | `flutter_screenutil` |
| Loading UI | `skeletonizer` |
| Assets codegen | `flutter_gen` |
| Local storage | `shared_preferences` |
| SVG | `flutter_svg` |
| Splash screen | `flutter_native_splash` |
| Firebase | `firebase_core` |
| Network logging | `pretty_dio_logger` |

---

## 🏗️ Architecture

The project follows a feature-first structure with a clean separation between data and presentation:

```
lib/
├── core/
│   ├── networking/     # Dio setup, endpoints, error handling
│   ├── routes/         # AppRouter & route names
│   ├── theme/          # Colors & text styles
│   ├── utils/          # Constants, validators & dialogs
│   └── widgets/        # Reusable widgets (AppButton, ArrowBack, ...)
├── feature/
│   └── <feature>/
│       ├── data/       # models, repo
│       └── presentation/
│           ├── cubit/  # state management
│           └── ui/     # screens & widgets
└── gen/                # Generated assets
```

---

## 🚀 Getting Started

**Prerequisites:** Flutter SDK installed ([guide](https://docs.flutter.dev/get-started/install)).

```bash
# 1. Clone the repository
git clone https://github.com/omarmahmouddev82/bookia-.git

# 2. Go to the project folder
cd bookia-

# 3. Install dependencies
flutter pub get

# 4. Generate assets (flutter_gen)
dart run build_runner build

# 5. Run the app
flutter run
```

---

## 👨‍💻 Author

**Omar Mahmoud**
[GitHub](https://github.com/omarmahmouddev82)
