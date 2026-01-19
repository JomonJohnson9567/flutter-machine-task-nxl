# Flutter Auth Machine Task (Provider Version)

A robust Flutter application demonstrating authentication workflows using **Provider** state management, **Clean Architecture** principles, and **Firebase Authentication**.

## 🚀 Features

-   **User Authentication**:
    -   Login with Email & Password.
    -   Registration with Name, Email, and Password.
    -   Secure Password Handling (visibility toggle).
    -   "Forgot Password" placeholder functionality.
-   **Form Validation**:
    -   Strict input formatting (e.g., denying spaces in email/password fields).
    -   Real-time and submission-based validation.
-   **Responsive Design**:
    -   Built with `flutter_screenutil` to adapt to various screen sizes.
    -   Modern UI with gradients and smooth transitions.
-   **State Management**:
    -   Managed entirely using the `provider` package for efficient state updates and UI rebuilding.
-   **Clean Architecture**:
    -   Structured into `Presentation`, `Domain`, and `Data` layers for scalability and maintainability.

## 🛠️ Tech Stack

-   **Framework**: [Flutter](https://flutter.dev/)
-   **Language**: [Dart](https://dart.dev/)
-   **State Management**: [Provider](https://pub.dev/packages/provider)
-   **Backend/Auth**: [Firebase Auth](https://firebase.google.com/docs/auth)
-   **Responsive UI**: [flutter_screenutil](https://pub.dev/packages/flutter_screenutil)
-   **Dependency Injection**: [GetIt](https://pub.dev/packages/get_it)

## 📂 Project Structure

The project follows a **Feature-First Clean Architecture**:

```
lib/
├── core/                   # Core utilities, constants (Colors, etc.)
├── features/
│   └── auth/               # Authentication Feature
│       ├── data/           # Data Layer (Repositories, Data Sources)
│       ├── domain/         # Domain Layer (Entities, UseCases)
│       └── presentation/   # Presentation Layer (Pages, Widgets, Providers)
│           ├── pages/
│           ├── providers/  # ChangeNotifier classes
│           └── widgets/
└── main.dart               # App Entry Point
```

## 📸 Screenshots

*(Add your screenshots here)*

| Login Screen | Register Screen |
|:---:|:---:|
| ![Login](path/to/login.png) | ![Register](path/to/register.png) |

## 🚀 Getting Started

### Prerequisites

-   [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
-   [Firebase Project](https://firebase.google.com/) set up.

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/yourusername/flutter_machine_task_auth_provider.git
    cd flutter_machine_task_auth_provider
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration**:
    -   Ensure `firebase_options.dart` is present and configured for your project (use `flutterfire configure`).

4.  **Run the App**:
    ```bash
    flutter run
    ```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request
