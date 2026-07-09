# Lamp Login Flutter App

A polished Flutter login experience inspired by a glowing lamp interface. The app combines animated UI, form validation, and a playful dodge-button interaction to create a memorable sign-in flow.

## Screenshots

> Screenshot placeholders for future updates.

- Login screen preview: ![Login screen placeholder](screenshots/login-screen.png)
- Password error state: ![Password error placeholder](screenshots/password-error.png)
- Success state: ![Success state placeholder](screenshots/success-state.png)

## Features

- Animated lamp and glow effects
- Interactive sign-in form with email and password validation
- Password visibility toggle
- Dodge-style sign-in button that moves away from the cursor
- Success feedback state after valid login
- Clean MVC-style project structure for maintainability

## Installation

### Prerequisites

- Flutter SDK 3.8.1 or newer
- Dart SDK compatible with the Flutter version
- Android Studio / VS Code with Flutter extensions

### Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/luqmanriaz/luqmanriaz437-dev.git
   cd luqmanriaz437-dev
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Required Flutter SDK

This project requires:

- Flutter SDK: `^3.8.1`

## Dependencies

The app currently uses:

- `flutter`
- `cupertino_icons: ^1.0.8`
- `flutter_lints: ^5.0.0` (dev dependency)

## Project Structure

```text
lib/
  controllers/
    login_controller.dart
  models/
    login_model.dart
  views/
    login_screen.dart
  main.dart
android/
ios/
web/
test/
pubspec.yaml
```

## Future Improvements

- Add real authentication integration
- Add theme switching support
- Improve accessibility and keyboard navigation
- Add unit and widget tests for the login flow
- Introduce localization support

## Publish to GitHub

If you want to publish this project to GitHub, run:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/your-username/your-repository.git
git push -u origin main
```

## License

This project is for learning and demonstration purposes.
