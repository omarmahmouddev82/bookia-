<h1 align="center">📚 Bookia App </h1>

<p align="center">
  A Flutter mobile app for an online bookstore with a complete shopping experience,
  from browsing and searching books to checkout, order tracking, and profile management.
</p>

<p align="center">
  <picture><img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" /></picture>
  <picture><img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" /></picture>
  <picture><img src="https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-blue" /></picture>
  <picture><img src="https://img.shields.io/badge/API-REST%20%2F%20Dio-orange" /></picture>
  <picture><img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green" /></picture>
</p>

---

## ✨ Features

### 🔐 Authentication
- Login and register with server error messages shown to the user
- Forgot password flow: send code, OTP verification, new password, and success screen
- Show / hide password in every password field

### 🛍️ Shopping
- 🏠 Home with auto-scrolling banner slider and best-seller books
- 🔎 Book search with results screen
- 📖 Book details with add to cart and wishlist
- ❤️ Wishlist (add / remove)
- 🛒 Cart with quantity controls, refreshed every time the cart tab opens
- 💳 Checkout with form validation and governorate selection, sends the order to the server

### 👤 Profile
- Profile screen with user info and options
- ✏️ Edit profile (name, phone, city, address) with photo upload from the gallery
- 🔒 Update password (current, new, and confirm password)
- 📦 My Orders list with pull to refresh, empty and error states
- 🧾 Order details with delivery address, books, and payment summary
- ❓ FAQ with expandable questions and answers
- ✉️ Contact us form, with name and email filled from the profile
- 📄 Privacy & terms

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
    <td align="center"><b>Edit Profile</b></td>
    <td align="center"><b>Reset / Update Password</b></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/4bda6d91-79df-47f8-9ce0-168e6e81add5" width="180"></td>
    <td><img src="assets/images/screens/edit_profile.png" width="180"></td>
    <td><img src="assets/images/screens/update_password.png" width="180"></td>
  </tr>
</table>

### Orders
<table>
  <tr>
    <td align="center"><b>My Orders</b></td>
    <td align="center"><b>Order Details</b></td>
  </tr>
  <tr>
    <td><img src="assets/images/screens/order_history.png" width="180"></td>
    <td><img src="assets/images/screens/order_details.png" width="180"></td>
  </tr>
</table>

### Help & Support
<table>
  <tr>
    <td align="center"><b>FAQ</b></td>
    <td align="center"><b>Contact Us</b></td>
    <td align="center"><b>Privacy & Terms</b></td>
  </tr>
  <tr>
    <td><img src="assets/images/screens/faq.png" width="180"></td>
    <td><img src="assets/images/screens/contact_us.png" width="180"></td>
    <td><img src="assets/images/screens/privacy_terms.png" width="180"></td>
  </tr>
</table>

---

## 🛠️ Tech Stack

| Category | Package |
|---|---|
| Framework | Flutter & Dart |
| State management | `flutter_bloc` (Cubit) |
| Networking | `dio` |
| Network logging | `pretty_dio_logger` |
| Local storage | `shared_preferences` (user token) |
| Image picking | `image_picker` (profile photo) |
| Responsive UI | `flutter_screenutil` |
| Loading UI | `skeletonizer` |
| Localization | `easy_localization` |
| Assets codegen | `flutter_gen` |
| SVG | `flutter_svg` |
| Splash screen | `flutter_native_splash` |
| Firebase | `firebase_core` |

---

## 🏗️ Architecture

The project follows a feature-first structure with a clean separation between data and presentation:

```
lib/
├── core/
│   ├── networking/       # Dio setup, endpoints, error handling
│   ├── routes/           # AppRouter & route names
│   ├── services/         # Local storage helper
│   ├── theme/            # Colors & text styles
│   ├── utils/            # Constants, validators & dialogs
│   └── widgets/          # Reusable widgets (AppButton, ArrowBack, ...)
├── feature/
│   ├── auth/             # Login & register
│   ├── forget_password/  # Send code, OTP, new password
│   ├── welcome/          # Welcome screen
│   ├── bottom_nav_bar/   # Main tabs
│   ├── home/             # Home & search
│   ├── book_details/     # Book details
│   ├── wishlist/         # Wishlist
│   ├── cart/             # Cart
│   ├── checkout/         # Checkout & place order
│   ├── profile/          # Profile & edit profile
│   ├── update_password/  # Update password
│   ├── faq/              # FAQ
│   ├── contact_us/       # Contact us form
│   ├── privacy_terms/    # Privacy & terms
│   └── order_history/    # My orders & order details
│       ├── data/         # models, repo
│       └── presentation/
│           ├── cubit/    # state management
│           └── ui/       # screens & widgets
└── gen/                  # Generated assets
```

### 🔄 Data Flow

```
UI (Screen)  →  Cubit  →  Repo  →  Dio  →  API
     ↑                                     │
     └──────────── States ←────────────────┘
```

- The screen asks the **Cubit**, the Cubit calls the **repo**, and the repo calls the API with **Dio**.
- The Cubit emits a state (Loading / Success / Error) and the screen rebuilds from it.
- Each feature talks to the API through its own **repo**, and the UI listens to a **Cubit**.
- Screens that share data share one Cubit (for example Profile and Edit Profile).
- Navigation uses named routes from `AppRouter`.

---

## ⚠️ Server Notes

The backend has some issues outside the app, so a few parts use a temporary fallback.
Each one is marked in the code with a `// Temporary` or `// Server issue` comment.

| Endpoint | Problem | What the app does |
|---|---|---|
| `forget-password` | Returns 500 and no email is sent | The flow moves through the screens without the code check |
| `place-order` | Returns 500 | Checkout still goes to the success screen |
| `order-history` | Empty, since no order can be placed | Shows demo orders; real orders show automatically when they exist |
| `faqs` | Returns an empty list | Shows demo questions; real questions show automatically when they exist |
| Privacy & Terms | No endpoint in the API | Shows static text |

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

```bash
# Run the tests
flutter test
```

---

## 👨‍💻 Author

**Omar Mahmoud**
[GitHub](https://github.com/omarmahmouddev82)
