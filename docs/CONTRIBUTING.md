# Contributing Guide

Guidelines for contributing to the Mobile Automation Framework.

---

## Code Standards

### File Naming

| Type | Convention | Example |
|------|------------|---------|
| Page Objects | `[platform]_[page]_page.robot` | `android_login_page.robot` |
| Test Suites | `[platform]_[feature]_tests.robot` | `ios_home_tests.robot` |
| Keywords | `[scope]_keywords.robot` | `base_keywords.robot` |
| Locators | `[platform]_locators.robot` | `android_locators.robot` |

### Keyword Naming

```robot
# Common keywords: Verb + Noun
Wait For Element Visible
Click Login Button

# Platform keywords: [Platform] + Verb + Noun
[Android] Perform Login
[iOS] Handle Permission Alert
```

### Variable Naming

```robot
# Locators: ${PAGE_ELEMENT_TYPE}
${LOGIN_EMAIL_INPUT}
${HOME_MENU_BUTTON}

# Test data: ${CATEGORY_NAME}
${VALID_EMAIL}
${TEST_PASSWORD}

# Configuration: ${CONFIG_SETTING}
${APPIUM_SERVER}
${PLATFORM_VERSION}
```

---

## Adding New Features

### 1. New Page Object

1. Create common page:
   ```
   pages/common/[feature]_page.robot
   ```

2. Create platform pages:
   ```
   pages/android/android_[feature]_page.robot
   pages/ios/ios_[feature]_page.robot
   ```

3. Add locators:
   ```
   resources/locators/android_locators.robot
   resources/locators/ios_locators.robot
   ```

### 2. New Test Suite

1. Create test file:
   ```
   tests/[platform]/[platform]_[feature]_tests.robot
   ```

2. Add required tags:
   ```robot
   Force Tags    [platform]    [feature]
   Default Tags  smoke
   ```

### 3. New Keyword

1. Determine scope (base, android, ios)
2. Add to appropriate keyword file
3. Document with `[Documentation]`

---

## Test Case Template

```robot
*** Test Cases ***
TC[XXX] - [Short Description]
    [Documentation]    Detailed description of what this test verifies
    [Tags]    smoke    critical    positive
    # Setup steps
    [Android] Verify Page Displayed
    # Action steps
    [Android] Perform Action
    # Verification steps
    [Android] Verify Result
```

---

## Pull Request Checklist

- [ ] Code follows naming conventions
- [ ] All new keywords have documentation
- [ ] Tests pass locally (`make dry-run`)
- [ ] No hardcoded values
- [ ] Locators added to locator files
- [ ] README updated if needed

---

## Testing Your Changes

```bash
# Validate syntax
make dry-run

# Run affected tests
make test-suite SUITE=path/to/test.robot

# Run lint
make lint
```
