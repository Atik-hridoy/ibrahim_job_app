# FVM Setup Guide

## ✅ FVM Configuration Complete

FVM (Flutter Version Management) has been successfully configured for this project.

### Current Configuration
- **Flutter Version**: 3.38.1
- **Dart Version**: 3.10.0
- **Channel**: Stable

### Files Created/Updated
- `.fvm/fvm_config.json` - FVM configuration file
- `.vscode/` - VS Code settings folder
- `README.md` - Updated with FVM instructions

## 🚀 Quick Start

### Using FVM Commands
```bash
# Run the app
fvm flutter run

# Get dependencies
fvm flutter pub get

# Build APK
fvm flutter build apk

# Run tests
fvm flutter test

# Clean build
fvm flutter clean
```

## 🔧 IDE Configuration

### VS Code
The `.vscode/settings.json` should contain:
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

### Android Studio / IntelliJ
1. Open Settings/Preferences
2. Navigate to `Languages & Frameworks > Flutter`
3. Set Flutter SDK path to: `[your_project_path]/.fvm/flutter_sdk`
4. Click Apply and OK

## 📝 Benefits of Using FVM

1. **Version Consistency**: Everyone on the team uses the same Flutter version
2. **Multiple Projects**: Different projects can use different Flutter versions
3. **Easy Switching**: Switch between Flutter versions quickly
4. **No Conflicts**: Isolated Flutter installations per project

## 🔄 Switching Flutter Versions

```bash
# Install a new version
fvm install 3.40.0

# Switch to a different version
fvm use 3.40.0

# List installed versions
fvm list

# Remove a version
fvm remove 3.38.1
```

## 🐛 Troubleshooting

### Issue: Command not found
**Solution**: Make sure FVM is installed and added to PATH
```bash
dart pub global activate fvm
```

### Issue: Flutter SDK not found in IDE
**Solution**: 
1. Restart your IDE after configuring FVM
2. Verify the path in IDE settings points to `.fvm/flutter_sdk`

### Issue: Dependencies not resolving
**Solution**: 
```bash
fvm flutter clean
fvm flutter pub get
```

## 📚 Additional Resources

- [FVM Official Documentation](https://fvm.app/)
- [FVM GitHub Repository](https://github.com/leoafarias/fvm)
- [Flutter Version Management Guide](https://fvm.app/docs/getting_started/overview)

## ⚠️ Important Notes

- The `.fvm/` folder is gitignored (SDK files are not committed)
- The `.fvm/fvm_config.json` file IS committed (version configuration)
- Always use `fvm flutter` instead of `flutter` when working on this project
- Team members need to run `fvm use 3.38.1` after cloning the repository

---

**Last Updated**: January 17, 2026
**Flutter Version**: 3.38.1
**FVM Version**: Latest
