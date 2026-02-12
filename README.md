# Mobile Automation Framework

A comprehensive mobile test automation framework using **Robot Framework** and **Appium** with **Page Object Model (POM)** design pattern. Supports both **Android** and **iOS** platforms.

---

## Features

- Page Object Model (POM) architecture
- Cross-platform support (Android & iOS)
- Makefile for easy command execution
- Parallel test execution with Pabot
- Configurable test environments
- Comprehensive keyword libraries
- Test data management
- Detailed reporting

---

## Prerequisites

### System Requirements

- Python 3.8+
- Node.js 16+ (for Appium)
- Java JDK 11+ (for Android)
- Xcode 14+ (for iOS, macOS only)

### For Android Testing

- Android SDK
- Android Emulator or physical device
- ADB (Android Debug Bridge)

### For iOS Testing (macOS only)

- Xcode with Command Line Tools
- iOS Simulator or physical device
- WebDriverAgent

---

## Quick Start

### 1. Clone and Setup

```bash
# Clone repository
cd Mobile_Automation

# Install dependencies
make setup

# Install Appium (if not installed)
make setup-appium
```

### 2. Configure Device

Edit configuration files in `config/`:

```yaml
# config/android_config.yaml
capabilities:
  deviceName: "Your_Device_Name"
  platformVersion: "14"
  appPackage: "com.your.app"
  appActivity: ".MainActivity"
```

```yaml
# config/ios_config.yaml
capabilities:
  deviceName: "iPhone 16 Pro"
  platformVersion: "18.6"
  bundleId: "com.your.app"
```

### 3. Start Appium Server

```bash
make start-appium
```

### 4. Run Tests

```bash
# Run Android smoke tests
make test-android-smoke

# Run iOS smoke tests
make test-ios-smoke

# Run all tests
make test-all
```

---

## Project Structure

```
Mobile_Automation/
├── config/                 # Configuration files
├── pages/                  # Page Objects
│   ├── common/            # Platform-independent
│   ├── android/           # Android-specific
│   └── ios/               # iOS-specific
├── resources/
│   ├── keywords/          # Reusable keywords
│   └── locators/          # Element locators
├── tests/
│   ├── common/            # Shared test setup
│   ├── android/           # Android test suites
│   └── ios/               # iOS test suites
├── data/                  # Test data
├── utils/                 # Utility functions
├── reports/               # Test reports
├── docs/                  # Documentation
├── Makefile              # Build commands
└── requirements.txt      # Dependencies
```

---

## Available Commands

Run `make help` to see all available commands:

### Setup Commands

| Command | Description |
|---------|-------------|
| `make install` | Install dependencies |
| `make setup` | Complete project setup |
| `make setup-appium` | Install Appium and drivers |

### Test Execution

| Command | Description |
|---------|-------------|
| `make test-android-smoke` | Run Android smoke tests |
| `make test-android-regression` | Run Android regression tests |
| `make test-android-all` | Run all Android tests |
| `make test-ios-smoke` | Run iOS smoke tests |
| `make test-ios-regression` | Run iOS regression tests |
| `make test-ios-all` | Run all iOS tests |
| `make test-all` | Run tests on both platforms |
| `make test-parallel` | Run tests in parallel |

### Custom Execution

```bash
# Run specific test suite
make test-suite SUITE=tests/android/android_login_tests.robot

# Run tests by tag
make test-android TAGS=login

# Run with specific platform
make test-by-tag PLATFORM=ios TAGS=smoke
```

### Utility Commands

| Command | Description |
|---------|-------------|
| `make start-appium` | Start Appium server |
| `make stop-appium` | Stop Appium server |
| `make clean` | Clean reports |
| `make open-report` | Open test report |
| `make lint` | Run code linting |
| `make dry-run` | Validate tests without execution |

### Device Management

| Command | Description |
|---------|-------------|
| `make list-android-devices` | List connected Android devices |
| `make list-ios-simulators` | List available iOS simulators |
| `make start-android-emulator EMU_NAME=Pixel_7` | Start Android emulator |
| `make start-ios-simulator SIM_NAME="iPhone 16 Pro"` | Start iOS simulator |

---

## Writing Tests

### Test Structure

```robot
*** Settings ***
Documentation     Test Suite Description
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test
Resource          ../common/test_setup.robot
Resource          ../../pages/android/android_login_page.robot

Force Tags        android    login
Default Tags      smoke

*** Test Cases ***
TC001 - Login With Valid Credentials
    [Documentation]    Verify user can login successfully
    [Tags]    smoke    critical
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${EMAIL}    ${PASSWORD}
    [Android] Verify Home Page Displayed
```

### Adding New Page Object

1. **Create common page** (`pages/common/new_page.robot`):

```robot
*** Keywords ***
Perform Action
    [Arguments]    ${locator}
    Wait And Click Element    ${locator}
```

2. **Create platform page** (`pages/android/android_new_page.robot`):

```robot
*** Keywords ***
[Android] Perform Action
    Perform Action    ${ANDROID_LOCATOR}
```

3. **Add locators** (`resources/locators/android_locators.robot`):

```robot
${NEW_PAGE_BUTTON}    id=com.app:id/btn_action
```

---

## Test Tags

| Tag | Purpose |
|-----|---------|
| `smoke` | Critical path tests |
| `regression` | Full regression suite |
| `critical` | Must-pass tests |
| `positive` | Happy path tests |
| `negative` | Error handling tests |
| `ui` | UI validation tests |
| `android` | Android-only tests |
| `ios` | iOS-only tests |
| `android-specific` | Android platform features |
| `ios-specific` | iOS platform features |

---

## Configuration

### Environment Variables

Create `.env` file (optional):

```bash
APPIUM_SERVER=http://127.0.0.1:4723
ANDROID_DEVICE=emulator-5554
IOS_DEVICE=iPhone 16 Pro
```

### Command Line Variables

```bash
# Override device
robot --variable DEVICE_NAME:"Pixel 7" tests/

# Override platform version
robot --variable ANDROID_VERSION:14 tests/android/
```

---

## Reports

Test reports are generated in the `reports/` directory:

- `report.html` - Summary report
- `log.html` - Detailed execution log
- `output.xml` - Machine-readable output

### View Reports

```bash
make open-report
```

---

## Troubleshooting

### Common Issues

| Issue | Solution |
|-------|----------|
| Appium connection failed | Run `make start-appium` |
| Device not found | Check `adb devices` or simulator status |
| Element not found | Increase timeout or check locator |
| iOS permission popup | Add permission handling in test |

### Debug Mode

```bash
# Run with verbose logging
robot --loglevel DEBUG tests/
```

---

## Documentation

- [Architecture Guide](docs/ARCHITECTURE.md) - Detailed architecture documentation
- [Contributing Guide](docs/CONTRIBUTING.md) - How to contribute
- [Locator Guide](docs/LOCATORS.md) - Locator strategies

---

## License

This project is proprietary and confidential.

---

## Support

For issues and questions, contact the QA team.
