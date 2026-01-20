# 💧 SipNudge - Hydration Tracker

A beautiful and intuitive Flutter application designed to help users track their daily water intake and maintain optimal hydration habits.

## 📋 Table of Contents

- [Features](#features)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Getting Started](#getting-started)
- [Technologies Used](#technologies-used)
- [Project Architecture](#project-architecture)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- **📊 Interactive Charts**
  - Bar chart visualization for daily drink completion rates
  - Line chart for hydration trends over time
  - Toggle between different chart types with smooth animations

- **📈 Advanced Analytics**
  - Weekly, Monthly, and Yearly data views
  - Real-time hydration statistics
  - Hydration source tracking
  - Period selector for flexible date range analysis

- **🎯 User-Friendly Interface**
  - Beautiful gradient backgrounds
  - Responsive design for all screen sizes
  - Loading skeletons for smooth data transitions
  - Intuitive navigation system

- **🔴 Interactive Bar Chart**
  - Click bars to highlight them in red
  - Circular tooltips showing hydration percentages
  - Color-coded visualization for quick insights

- **⚡ State Management**
  - BLoC pattern implementation
  - Efficient state handling
  - Clean separation of concerns

## 📁 Project Structure

```
lib/
├── bloc/
│   ├── analysis_bloc.dart
│   ├── analysis_event.dart
│   └── analysis_state.dart
├── data/
│   ├── hydration_repository.dart
│   ├── mock_data.dart
│   └── mock_hydration_db.dart
├── models/
│   └── hydration_stats.dart
├── navigation/
│   ├── router.dart
│   └── router_config.dart
├── screens/
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── screens/
│   │       ├── drinkcompletion_card.dart
│   │       ├── hydrationsource_card.dart
│   │       └── period_selector.dart
│   ├── analysis/
│   ├── goals/
│   └── settings/
├── utils/
│   ├── color.dart
│   ├── styles.dart
│   └── widgets/
├── gen/
│   └── assets.gen.dart
└── main.dart
```

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (^3.9.0 or higher)
- **Dart** (included with Flutter)
- **Git**
- **Android Studio** or **Xcode** (for iOS development)

## 🚀 Installation & Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd sipnudge_task
```

### 2. Get Flutter Packages

```bash
flutter pub get
```

### 3. Generate Build Files (if needed)

```bash
flutter pub run build_runner build
```

### 4. Run the Application

```bash
flutter run
```

## 🎯 Getting Started

### First Launch

1. Open the application
2. Navigate through the Home screen to view your hydration statistics
3. Use the period selector to switch between Weekly, Monthly, or Yearly views
4. Interact with the bar chart by clicking on individual bars to highlight them
5. View the circular tooltips displaying hydration percentages

### Key Navigation

- **Home Screen**: View daily hydration statistics and completion rates
- **Analysis Screen**: Access detailed hydration analytics
- **Goals Screen**: Set and track hydration goals
- **Settings Screen**: Configure app preferences

## 🛠️ Technologies Used

### Core Framework
- **Flutter** - UI framework for cross-platform development
- **Dart** - Programming language

### State Management
- **flutter_bloc** (^9.1.1) - BLoC pattern implementation
- **equatable** (^2.0.8) - Value equality comparisons

### Charts & Visualization
- **fl_chart** (^1.1.1) - Beautiful and interactive charts

### Routing
- **go_router** (^17.0.1) - Declarative routing system

### UI & Assets
- **flutter_svg** (^2.2.3) - SVG asset support
- **skeletonizer** (^2.1.2) - Loading skeleton animations
- **cupertino_icons** (^1.0.8) - iOS-style icons

### Utilities
- **intl** (^0.20.2) - Internationalization and localization

### Development Tools
- **build_runner** - Code generation tool
- **flutter_gen_runner** - Asset generation
- **flutter_lints** (^5.0.0) - Linting rules

## 🏗️ Project Architecture

This project follows the **BLoC (Business Logic Component)** architectural pattern:

```
UI Layer (Screens)
    ↓
BLoC Layer (Business Logic)
    ↓
Data Layer (Repository & Database)
```

### Key Components

- **BLoC**: `AnalysisBloc` handles state management for hydration data
- **Repository**: `HydrationRepository` manages data operations
- **Database**: `MockHydrationDatabase` provides sample data
- **Models**: `HydrationModel`, `HydrationStats` for data structure

## 🔄 Development Workflow

### Hot Reload During Development
```bash
flutter run
# Then press 'r' in the terminal for hot reload
```

### Run Tests
```bash
flutter test
```

### Build for Production
```bash
# Android
flutter build apk

# iOS
flutter build ios
```

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (12.0+)
- ✅ Web (Chrome, Firefox, Safari)
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support, questions, or bug reports, please create an issue in the repository.

---

**Made with ❤️ for better hydration habits**
