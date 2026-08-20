# Client Management System (testss)

A robust Flutter application designed for managing client records with local database persistence, GPS location tracking, and a clean, modern UI.

## 🚀 Features

- **CRUD Operations**: Add, View, Edit, and Delete client records.
- **Local Persistence**: Powered by SQLite (`sqflite`) for reliable offline data storage.
- **State Management**: Implemented using **Riverpod** (StateNotifierProvider).
- **Location Services**: Automatic and manual GPS coordinate fetching using `geolocator`.
- **Search & Filter**: Real-time client name search and status filtering (Pending/Completed).
- **Responsive UI**: Built with `sizer` for consistent display across all screen sizes.
- **Global Components**: Reusable custom widgets (Fields, Dialogs, Radio Buttons).

## 🏗️ Architecture: MVVM + Clean Architecture

This project follows the **MVVM (Model-View-ViewModel)** design pattern combined with principles of **Clean Architecture** to ensure maintainability, scalability, and testability.

### Layers:
1.  **Model**: Defines the data structures (e.g., `Client` model) and handles data mapping (JSON/Map serialization).
2.  **View**: The UI layer. Flutter widgets that observe state and react to user input. Views communicate only with ViewModels (Providers).
3.  **ViewModel (Providers)**: Managed by Riverpod. These handle the business logic, communicate with services/repositories, and expose state to the Views.
4.  **Local Storage (Repository/Service)**: Encapsulates SQLite database operations in `DatabaseHelper`.

### Project Structure:
```text
lib/
├── Clients/             # Client feature module
│   └── view/            # UI screens for adding/editing/viewing clients
├── HomePage/            # Dashboard module
│   └── view/            # Main list view with search and filters
├── Login/               # Authentication module
│   └── view/            # Login screen
├── LocalStorage/        # Data Layer
│   ├── client_model.dart     # Data entity
│   ├── client_provider.dart  # Riverpod logic (ViewModel)
│   ├── database_helper.dart  # SQLite implementation
│   └── location_provider.dart # GPS logic
└── GlobalComponents/    # Shared reusable widgets and constants
```

## 🛠️ Tech Stack

- **Flutter SDK**: `^3.11.0`
- **Riverpod**: State management.
- **SQLite**: Local relational database.
- **Geolocator**: GPS hardware integration.
- **Intl**: Date formatting.
- **Google Fonts**: Typography.
- **Sizer**: Responsive layout scaling.

## 📏 Code Standards & Best Practices

- **Clean Code**: Adherence to SOLID principles.
- **Naming Conventions**: `lower_case_with_underscores` for files, `PascalCase` for classes, and `camelCase` for variables/methods.
- **Modularization**: Features are grouped by folder to minimize coupling.
- **Immutability**: Using `copyWith` methods in models to maintain immutable state.
- **Async Safety**: Proper use of `Future` and `AsyncValue` to handle loading and error states.
- **Resource Management**: Controllers and providers are properly disposed of to prevent memory leaks.

## ⚙️ Setup Instructions

1.  **Clone the repository**:
    ```bash
    git clone [repository-url]
    ```
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Location Permissions**:
    - **Android**: Permissions are pre-configured in `AndroidManifest.xml`.
    - **iOS**: (If targeting) Add `NSLocationWhenInUseUsageDescription` to `Info.plist`.
4.  **Run the app**:
    ```bash
    flutter run
    ```

---
Developed with ❤️ using Flutter.
