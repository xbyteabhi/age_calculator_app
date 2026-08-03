# ⏳ Age Calculator

A clean, modern, and accurate age calculator built with **Flutter**. Calculate your exact age in years, months, days, hours, minutes, and seconds with a beautiful and responsive interface.

---

## 📱 Screenshots

<img src="screenshots/image1.png" width="250" alt="Home Screen img1">
<img src="screenshots/image2.png" width="250" alt="Home Screen img2">

---

## ✨ Features

### 🎂 Age Calculation

- Calculate exact age from date of birth
- Live age calculation
- Years, months, and days
- Total months
- Total weeks
- Total days
- Total hours
- Total minutes
- Total seconds

### 📅 Date Support
- Easy date picker
- Prevents future date selection
- Supports historical dates
- Leap year handling
- Accurate month/day calculations

### 🎨 User Interface
- Clean Material Design
- Minimal and modern UI
- Smooth animations

### ⚡ Performance
- Fast calculations
- Lightweight
- Offline support
- Optimized Flutter widgets

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (Latest Stable)
- Dart SDK
- Android Studio or VS Code
- Android Emulator or Physical Device

### Installation

1. Clone the repository

```bash
git clone https://github.com/xbyteabhi/age_calculator_app.git
```

2. Navigate to the project

```bash
cd age_calculator_app
```

3. Install dependencies

```bash
flutter pub get
```

4. Run the app

```bash
flutter run
```

---

## 📂 Project Structure

```
lib/
│
├── constants/
│   └── app_colors.dart          # Application color constants
│
├── models/
│   └── age_result.dart          # Age result data model
│
├── screens/
│   └── home_screen.dart         # Main application screen
│
├── services/
│   ├── age_calculator.dart      # Age calculation logic
│   ├── birthday_service.dart    # Birthday & next birthday calculations
│   └── zodiac_services.dart     # Zodiac calculations
│
├── theme/
│   └── app_theme.dart           # App theme configuration
│
├── widgets/
│   ├── action_button.dart       # Reusable action buttons 
│   ├── age_card.dart            # Displays calculated age
│   ├── date_picker_card.dart    # Date selection widget
│   ├── header.dart              # App header
│   ├── info_section.dart        # Information section
│   ├── info_tile.dart           # Individual info tile
│   └── stat_card.dart           # Statistics card
│
└── main.dart                    # Application entry point
```

---

## 🛠 Built With

- Flutter
- Dart
- Material Design

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create a feature branch

```bash
git checkout -b feature-name
```

3. Commit your changes

```bash
git commit -m "Add new feature"
```

4. Push to your branch

```bash
git push origin feature-name
```

5. Open a Pull Request

---

## 🐞 Bug Reports

If you find a bug, please open an issue describing:

- Device
- Android/iOS Version
- Flutter Version
- Steps to reproduce
- Screenshots (if applicable)

---

## ⭐ Support

If you like this project, consider giving it a ⭐ on GitHub.

---

## 📄 License

This project is licensed under the MIT License.

---

## 👨‍💻 Developer

Made with ❤️ using Flutter.