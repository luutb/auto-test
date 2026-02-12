# Architecture Documentation

## Mobile Automation Framework - Page Object Model (POM)

---

## 1. Overview

This framework implements the **Page Object Model (POM)** design pattern for mobile test automation using Robot Framework and Appium. It supports both **Android** and **iOS** platforms with a unified, maintainable architecture.

### Key Principles

- **Separation of Concerns**: Test logic is separated from page structure and element locators
- **Reusability**: Common functionality is shared across platforms
- **Maintainability**: Changes to UI only require updates in one place
- **Scalability**: Easy to add new pages, tests, and platforms

---

## 2. Project Structure

```
Mobile_Automation/
├── config/                      # Configuration files
│   ├── android_config.yaml      # Android-specific settings
│   ├── ios_config.yaml          # iOS-specific settings
│   └── common_config.yaml       # Shared configuration
│
├── pages/                       # Page Objects (POM)
│   ├── common/                  # Platform-independent pages
│   │   ├── base_page.robot      # Abstract base page
│   │   ├── login_page.robot     # Login page actions
│   │   └── home_page.robot      # Home page actions
│   ├── android/                 # Android-specific pages
│   │   ├── android_login_page.robot
│   │   └── android_home_page.robot
│   └── ios/                     # iOS-specific pages
│       ├── ios_login_page.robot
│       └── ios_home_page.robot
│
├── resources/                   # Shared resources
│   ├── keywords/                # Reusable keywords
│   │   ├── base_keywords.robot  # Common keywords
│   │   ├── android_keywords.robot
│   │   └── ios_keywords.robot
│   └── locators/                # Element locators
│       ├── android_locators.robot
│       └── ios_locators.robot
│
├── tests/                       # Test suites
│   ├── common/                  # Shared test setup
│   │   └── test_setup.robot
│   ├── android/                 # Android test suites
│   │   ├── android_login_tests.robot
│   │   └── android_home_tests.robot
│   └── ios/                     # iOS test suites
│       ├── ios_login_tests.robot
│       └── ios_home_tests.robot
│
├── data/                        # Test data
│   ├── credentials/             # User credentials
│   └── testdata/                # Test data files
│
├── utils/                       # Utility functions
│   └── data_helpers.py
│
├── reports/                     # Test reports output
├── docs/                        # Documentation
├── Makefile                     # Build commands
├── requirements.txt             # Python dependencies
└── .gitignore
```

---

## 3. Architecture Layers

### Layer Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                      TEST SUITES                            │
│    (android_login_tests.robot, ios_home_tests.robot)        │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                     PAGE OBJECTS                            │
│  ┌─────────────────┐  ┌─────────────────────────────────┐  │
│  │  Common Pages   │  │    Platform-Specific Pages      │  │
│  │  (base_page,    │◄─┤  (android_login, ios_login)     │  │
│  │   login_page)   │  └─────────────────────────────────┘  │
│  └─────────────────┘                                        │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      KEYWORDS                               │
│  ┌────────────────┐ ┌────────────┐ ┌───────────────────┐   │
│  │ Base Keywords  │ │  Android   │ │   iOS Keywords    │   │
│  │   (common)     │ │  Keywords  │ │                   │   │
│  └────────────────┘ └────────────┘ └───────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      LOCATORS                               │
│  ┌──────────────────────┐  ┌──────────────────────┐        │
│  │  Android Locators    │  │    iOS Locators      │        │
│  │  (resource-id, xpath)│  │  (accessibility_id)  │        │
│  └──────────────────────┘  └──────────────────────┘        │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                   APPIUM LIBRARY                            │
│              (Robot Framework AppiumLibrary)                │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    APPIUM SERVER                            │
│              (UiAutomator2 / XCUITest)                      │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌──────────────────────┐          ┌───────────────────────┐
│   Android Device/    │          │   iOS Device/         │
│     Emulator         │          │    Simulator          │
└──────────────────────┘          └───────────────────────┘
```

---

## 4. Component Details

### 4.1 Configuration Layer

**Purpose**: Centralize all configuration settings

```yaml
# config/android_config.yaml
capabilities:
  platformName: "Android"
  automationName: "UiAutomator2"
  deviceName: "Android Emulator"
  appPackage: "com.sapo.dev"
```

**Benefits**:
- Easy environment switching
- No hardcoded values in tests
- Support for multiple device profiles

### 4.2 Page Objects Layer

**Purpose**: Encapsulate UI element interactions

```
pages/
├── common/           # Platform-agnostic actions
│   └── login_page.robot
│       ├── Input Email
│       ├── Input Password
│       └── Click Login Button
│
└── android/          # Platform-specific implementations
    └── android_login_page.robot
        ├── [Android] Verify Login Page
        └── [Android] Perform Login
```

**Naming Convention**:
- Common: `Verb + Noun` (e.g., `Input Email`)
- Platform: `[Platform] Verb + Noun` (e.g., `[Android] Perform Login`)

### 4.3 Keywords Layer

**Purpose**: Provide reusable action keywords

| File | Purpose |
|------|---------|
| `base_keywords.robot` | Common actions (wait, click, input) |
| `android_keywords.robot` | Android-specific (back button, toast) |
| `ios_keywords.robot` | iOS-specific (alerts, gestures) |

### 4.4 Locators Layer

**Purpose**: Centralize element identification

**Android Locators**:
```robot
${LOGIN_BUTTON}    id=com.sapo.dev:id/btn_login
```

**iOS Locators**:
```robot
${LOGIN_BUTTON}    accessibility_id=loginButton
```

**Naming Convention**: `${PAGE_ELEMENT_TYPE}`
- Example: `${LOGIN_EMAIL_INPUT}`, `${HOME_MENU_BUTTON}`

### 4.5 Test Layer

**Purpose**: Define test scenarios

```robot
*** Test Cases ***
TC001 - Login With Valid Credentials
    [Documentation]    Verify user can login with valid credentials
    [Tags]    smoke    critical
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${EMAIL}    ${PASSWORD}
    [Android] Verify Home Page Displayed
```

---

## 5. Data Flow

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│  Test Suite  │────▶│  Page Object │────▶│   Keywords   │
│              │     │              │     │              │
│ - Test Data  │     │ - Actions    │     │ - Waits      │
│ - Assertions │     │ - Locators   │     │ - Clicks     │
└──────────────┘     └──────────────┘     └──────────────┘
                                                 │
                                                 ▼
                                          ┌──────────────┐
                                          │   Appium     │
                                          │   Server     │
                                          └──────────────┘
```

---

## 6. Cross-Platform Strategy

### Approach: Parallel Page Objects

```
          ┌─────────────────────────────────────┐
          │         Common Page                 │
          │   (Platform-independent logic)      │
          └─────────────────────────────────────┘
                          │
          ┌───────────────┴───────────────┐
          ▼                               ▼
┌──────────────────┐           ┌──────────────────┐
│   Android Page   │           │    iOS Page      │
│ (Android-specific│           │ (iOS-specific    │
│  locators &      │           │  locators &      │
│  behaviors)      │           │  behaviors)      │
└──────────────────┘           └──────────────────┘
```

### Platform Selection

```robot
# Via command line
robot --variable PLATFORM:android tests/

# In test setup
Run Keyword If    '${PLATFORM}' == 'android'
...    Open Android App
...    ELSE
...    Open iOS App
```

---

## 7. Best Practices

### 7.1 Page Object Guidelines

1. **Single Responsibility**: Each page object represents one screen
2. **No Assertions**: Page objects contain actions, not verifications
3. **Return Self**: Methods can be chained for fluent API
4. **Meaningful Names**: Keywords should describe business actions

### 7.2 Locator Guidelines

1. **Prefer Stable Locators**:
   - Android: `resource-id` > `content-desc` > `xpath`
   - iOS: `accessibility_id` > `predicate` > `class chain`

2. **Avoid Fragile Locators**:
   - No index-based xpaths: `//button[1]`
   - No text-based locators (language dependent)

### 7.3 Test Guidelines

1. **Independent Tests**: Each test can run standalone
2. **Clear Documentation**: Test purpose should be obvious
3. **Proper Tagging**: Use tags for filtering (smoke, regression)
4. **Data Driven**: Externalize test data

---

## 8. Extending the Framework

### Adding a New Page

1. Create common page in `pages/common/`:
```robot
# pages/common/cart_page.robot
*** Keywords ***
Add Item To Cart
    [Arguments]    ${add_button_locator}
    Wait And Click Element    ${add_button_locator}
```

2. Create platform pages:
```robot
# pages/android/android_cart_page.robot
*** Keywords ***
[Android] Add Item To Cart
    Add Item To Cart    ${CART_ADD_BUTTON}
```

3. Add locators:
```robot
# resources/locators/android_locators.robot
${CART_ADD_BUTTON}    id=com.sapo.dev:id/btn_add
```

4. Create tests:
```robot
# tests/android/android_cart_tests.robot
TC001 - Add Item To Cart
    [Android] Add Item To Cart
    [Android] Verify Item In Cart
```

### Adding a New Platform

1. Create platform config: `config/[platform]_config.yaml`
2. Create platform keywords: `resources/keywords/[platform]_keywords.robot`
3. Create platform locators: `resources/locators/[platform]_locators.robot`
4. Create platform pages: `pages/[platform]/`
5. Create platform tests: `tests/[platform]/`
6. Update `test_setup.robot` with new platform handling

---

## 9. CI/CD Integration

### GitHub Actions Example

```yaml
name: Mobile Tests

on: [push, pull_request]

jobs:
  android-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Setup
        run: make setup
      - name: Start Appium
        run: make start-appium
      - name: Run Tests
        run: make test-android-smoke

  ios-tests:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v3
      - name: Setup
        run: make setup
      - name: Run Tests
        run: make test-ios-smoke
```

---

## 10. Troubleshooting

| Issue | Solution |
|-------|----------|
| Element not found | Check locator, increase timeout |
| Appium connection failed | Verify server is running |
| iOS permission popup | Use `Handle iOS Permission Alert` |
| Android toast not captured | Use UiAutomator2 locator |

---

## 11. Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2024-01 | Initial POM implementation |

---

*Document maintained by: QA Team*
