# Job App by Ibrahim

A professional Flutter job application built with GetX architecture for connecting job seekers with employers.

## 📱 Features

### Authentication & Onboarding
- **Splash Screen**: Animated splash with app logo
- **Onboarding**: 4 swipeable screens introducing app features
- **Role Selection**: Choose between Job Seeker or Business Owner
- **Sign Up**: Complete registration with phone verification
- **Sign In**: Quick login with phone number
- **OTP Verification**: Secure 6-digit OTP with countdown timer

### User Registration Flow
- **Document Upload**: 
  - Job Seekers: National ID, Selfie, Certificate (optional)
  - Business Owners: National ID, Selfie
- **Category Selection**: Choose work categories (Waiter, Nursing, Cleaning, etc.)
- **Pending Approval**: Application review status screen

## 🏗️ Architecture

### GetX Pattern
The app follows a clean GetX architecture with strict separation of concerns:

```
lib/
├── app/
│   ├── core/
│   │   ├── theme/          # App theme configuration
│   │   └── utils/          # Utilities and constants
│   ├── data/
│   │   ├── models/         # Data models
│   │   └── providers/      # API providers
│   ├── modules/            # Feature modules
│   │   ├── [module_name]/
│   │   │   ├── bindings/   # Dependency injection
│   │   │   ├── controllers/# Business logic only
│   │   │   ├── views/      # UI only
│   │   │   └── widgets/    # Reusable widgets
│   └── routes/             # Navigation routes
└── main.dart
```

### Key Principles
- **Views**: UI components only, no business logic
- **Controllers**: Business logic only, no UI code
- **Bindings**: Dependency injection for each module
- **Widgets**: Reusable UI components

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6                    # State management & routing
  country_code_picker: ^3.0.0    # Country code selection
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.38.1 via FVM recommended)
- Dart SDK (3.10.0)
- FVM (Flutter Version Management)
- Android Studio / VS Code
- Git

### Installation

1. **Install FVM** (if not already installed)
```bash
# Windows (using Chocolatey)
choco install fvm

# macOS (using Homebrew)
brew tap leoafarias/fvm
brew install fvm

# Or install via Dart pub
dart pub global activate fvm
```

2. **Clone the repository**
```bash
git clone https://github.com/Atik-hridoy/ibrahim_job_app.git
cd ibrahim_job_app
```

3. **Setup Flutter version with FVM**
```bash
fvm use 3.38.1
```

4. **Install dependencies**
```bash
fvm flutter pub get
```

5. **Add assets**
Place the following images in `assets/images/`:
- `splash.png`
- `verify logo.png`
- `sign up logo 1.png`
- `business owner logo.png`
- `google.png`

Place icons in `assets/icons/`:
- `upload icon.png`

4. **Run the app**
```bash
fvm flutter run
```

## � FsVM Configuration

This project uses FVM to manage Flutter versions. The configured version is **3.38.1**.

### FVM Commands
```bash
# Use the project's Flutter version
fvm use 3.38.1

# Run Flutter commands with FVM
fvm flutter pub get
fvm flutter run
fvm flutter build apk

# Check current Flutter version
fvm flutter --version

# List installed Flutter versions
fvm list

# Install a specific Flutter version
fvm install 3.38.1
```

### IDE Setup

#### VS Code
Add to `.vscode/settings.json`:
```json
{
  "dart.flutterSdkPath": ".fvm/flutter_sdk",
  "search.exclude": {
    "**/.fvm": true
  },
  "files.watcherExclude": {
    "**/.fvm": true
  }
}
```

#### Android Studio / IntelliJ
1. Go to `Languages & Frameworks > Flutter`
2. Set Flutter SDK path to: `[project_path]/.fvm/flutter_sdk`

## 📱 User Flows

### Job Seeker Registration
1. Splash Screen
2. Onboarding (4 screens)
3. Sign In/Sign Up selection
4. Role Selection → Select "Job Seeker"
5. Sign Up Form (Name, Email, Phone)
6. OTP Verification
7. Document Upload (3 fields: ID, Selfie, Certificate)
8. Select Category
9. Pending Approval
10. Home

### Business Owner Registration
1. Splash Screen
2. Onboarding (4 screens)
3. Sign In/Sign Up selection
4. Role Selection → Select "Business Owner"
5. Sign Up Form (Name, Email, Phone)
6. OTP Verification
7. Document Upload (2 fields: ID, Selfie)
8. Select Category
9. Pending Approval
10. Home

### Sign In Flow
1. Splash Screen
2. Onboarding (4 screens)
3. Sign In Screen
4. Enter Phone Number
5. OTP Verification
6. Home

## 🎨 Design System

### Colors
- **Primary**: `#3164E6` (Blue)
- **Background**: `#FFFFFF` (White)
- **Secondary Background**: `#F8F9FA` (Light Gray)
- **Text Primary**: `#101727` (Dark)
- **Text Secondary**: `#697282` (Gray)
- **Success**: `#00BFA5` (Teal)
- **Selected**: `#E8EEFF` (Light Blue)

### Typography
- **Primary Font**: Arial
- **Secondary Font**: Inter
- **Title**: 24-28px, Bold
- **Body**: 14-16px, Regular
- **Caption**: 12-14px, Regular

## 📂 Module Structure

### Example: Auth Module
```
auth/
├── bindings/
│   └── auth_binding.dart          # Dependency injection
├── controllers/
│   └── auth_controller.dart       # Business logic
├── views/
│   └── auth_view.dart             # Main screen
└── widgets/
    ├── auth_header.dart           # Reusable header
    ├── phone_input.dart           # Phone input field
    ├── continue_button.dart       # Continue button
    └── signup_link.dart           # Sign up link
```

## 🔧 Configuration

### Routes
All routes are defined in `lib/app/routes/app_routes.dart`:
- `/splash` - Splash screen
- `/onboarding` - Onboarding screens
- `/auth` - Sign in screen
- `/role-selection` - Role selection
- `/signup` - Sign up form
- `/otp` - OTP verification
- `/document-upload` - Job seeker documents
- `/business-document-upload` - Business owner documents
- `/select-category` - Category selection
- `/pending-approval` - Approval status
- `/home` - Home screen

### Assets
Configure in `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
    - assets/fonts/
```

## 🧪 Testing

### Run Tests
```bash
fvm flutter test
```

### Run with Coverage
```bash
fvm flutter test --coverage
```

## 📱 Build

### Android
```bash
fvm flutter build apk --release
```

### iOS
```bash
fvm flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Code Style

### GetX Best Practices
- Use `Get.put()` for immediate initialization
- Use `Get.lazyPut()` for lazy loading
- Always dispose controllers in `onClose()`
- Use `.obs` for reactive variables
- Use `Obx()` or `GetBuilder()` for UI updates

### Naming Conventions
- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables**: `camelCase`
- **Constants**: `UPPER_SNAKE_CASE`

## 🐛 Known Issues

- Document upload currently shows placeholder messages (file picker not implemented)
- Camera functionality for selfie not implemented
- OTP verification is simulated (no backend integration)

## 🔮 Future Enhancements

- [ ] Backend API integration
- [ ] Real file picker implementation
- [ ] Camera integration for selfie
- [ ] Push notifications
- [ ] Job listing and search
- [ ] Chat functionality
- [ ] Payment integration
- [ ] Profile management
- [ ] Job application tracking

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Authors

- **Ibrahim** - Initial work

## 🙏 Acknowledgments

- GetX package for state management
- Flutter team for the amazing framework
- Country Code Picker package

## 📞 Support

For support, email: [atik.hridoy.00@gmail.com]

## 🔗 Links

- **Repository**: https://github.com/Atik-hridoy/ibrahim_job_app
- **Issues**: https://github.com/Atik-hridoy/ibrahim_job_app/issues

---

Made with ❤️ using Flutter & GetX
