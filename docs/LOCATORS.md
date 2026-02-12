# Locator Guide

This guide explains the locator strategies used in the Mobile Automation Framework.

---

## Locator Strategy Priority

### Android

| Priority | Strategy | Example | When to Use |
|----------|----------|---------|-------------|
| 1 | resource-id | `id=com.app:id/btn_login` | Best option, most stable |
| 2 | accessibility id | `accessibility_id=loginButton` | For content-desc attributes |
| 3 | UiSelector | `android=new UiSelector().text("Login")` | Complex queries |
| 4 | XPath | `xpath=//android.widget.Button[@text='Login']` | Last resort |

### iOS

| Priority | Strategy | Example | When to Use |
|----------|----------|---------|-------------|
| 1 | accessibility id | `accessibility_id=loginButton` | Best option |
| 2 | iOS Predicate | `-ios predicate string:label == "Login"` | Complex queries |
| 3 | iOS Class Chain | `-ios class chain:**/XCUIElementTypeButton[1]` | Hierarchical queries |
| 4 | XPath | `xpath=//XCUIElementTypeButton[@name='Login']` | Last resort |

---

## Naming Convention

```
${PAGE_ELEMENT_TYPE}
```

**Examples:**
- `${LOGIN_EMAIL_INPUT}` - Login page, email input field
- `${HOME_MENU_BUTTON}` - Home page, menu button
- `${CART_CHECKOUT_BUTTON}` - Cart page, checkout button
- `${COMMON_LOADING_INDICATOR}` - Shared loading indicator

---

## Android Locator Examples

### Resource ID (Recommended)

```robot
# Standard format
${LOGIN_BUTTON}    id=com.sapo.dev:id/btn_login

# Short format (if unique)
${LOGIN_BUTTON}    id=btn_login
```

### UiSelector

```robot
# By text
${LOGIN_BY_TEXT}    android=new UiSelector().text("Login")

# By description
${LOGIN_BY_DESC}    android=new UiSelector().description("Login button")

# Partial text
${SEARCH_RESULT}    android=new UiSelector().textContains("Result")

# By class and text
${BUTTON}    android=new UiSelector().className("android.widget.Button").text("Submit")

# Scrollable
${ITEM_IN_LIST}    android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("Item"))
```

### XPath

```robot
# By resource-id
${ELEMENT}    xpath=//android.widget.Button[@resource-id='com.app:id/btn']

# By text
${ELEMENT}    xpath=//android.widget.TextView[@text='Hello']

# By index
${FIRST_ITEM}    xpath=(//android.widget.TextView)[1]

# Parent-child
${CHILD}    xpath=//android.view.ViewGroup[@resource-id='parent']/android.widget.TextView
```

---

## iOS Locator Examples

### Accessibility ID (Recommended)

```robot
# Simple accessibility id
${LOGIN_BUTTON}    accessibility_id=loginButton

# With spaces
${SUBMIT_BUTTON}    accessibility_id=Submit Button
```

### iOS Predicate String

```robot
# Exact match
${BUTTON}    -ios predicate string:label == "Login"

# Contains
${SEARCH}    -ios predicate string:label CONTAINS "Search"

# Multiple conditions
${ELEMENT}    -ios predicate string:type == "XCUIElementTypeButton" AND label == "Login"

# Begins with
${ITEM}    -ios predicate string:name BEGINSWITH "Item"

# Case insensitive
${TEXT}    -ios predicate string:label ==[c] "hello"
```

### iOS Class Chain

```robot
# Direct child
${CELL}    -ios class chain:**/XCUIElementTypeCell[1]

# Multiple levels
${BUTTON}    -ios class chain:**/XCUIElementTypeTable/XCUIElementTypeCell[2]/XCUIElementTypeButton

# By label
${ELEMENT}    -ios class chain:**/XCUIElementTypeButton[`label == "Login"`]

# Index
${THIRD_ITEM}    -ios class chain:**/XCUIElementTypeStaticText[3]
```

---

## Best Practices

### DO

1. **Use stable attributes**
   ```robot
   # Good - resource-id is stable
   ${BUTTON}    id=com.app:id/btn_submit
   ```

2. **Use accessibility identifiers**
   ```robot
   # Good - accessibility id is preferred for iOS
   ${BUTTON}    accessibility_id=submitButton
   ```

3. **Keep locators centralized**
   ```robot
   # All locators in resources/locators/
   Resource    ../../resources/locators/android_locators.robot
   ```

4. **Use meaningful names**
   ```robot
   # Clear naming
   ${LOGIN_PASSWORD_INPUT}
   ${HOME_NAVIGATION_MENU}
   ```

### DON'T

1. **Avoid index-only XPath**
   ```robot
   # Bad - fragile
   ${BUTTON}    xpath=//button[3]
   ```

2. **Avoid text-based locators for multi-language apps**
   ```robot
   # Bad - will break with language change
   ${BUTTON}    xpath=//button[@text='Login']
   ```

3. **Avoid deeply nested XPath**
   ```robot
   # Bad - fragile and slow
   ${ELEMENT}    xpath=//div/div/div/span/button
   ```

4. **Don't hardcode locators in tests**
   ```robot
   # Bad
   Click Element    id=com.app:id/btn_login

   # Good
   Click Element    ${LOGIN_BUTTON}
   ```

---

## Finding Locators

### Android

1. **Appium Inspector**
   - Connect device/emulator
   - Launch Appium Inspector
   - Start session with desired capabilities
   - Click elements to see attributes

2. **ADB UIAutomator**
   ```bash
   adb shell uiautomator dump /sdcard/ui.xml
   adb pull /sdcard/ui.xml
   ```

3. **Android Studio Layout Inspector**
   - Tools > Layout Inspector
   - Select running process

### iOS

1. **Appium Inspector**
   - Same as Android

2. **Xcode Accessibility Inspector**
   - Xcode > Open Developer Tool > Accessibility Inspector

3. **WebDriverAgent Inspector**
   - Navigate to `http://localhost:8100/inspector` during session

---

## Locator Debugging

```robot
*** Keywords ***
Debug Element
    [Arguments]    ${locator}
    ${text}=    Get Text    ${locator}
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    ${attributes}=    Get Element Attribute    ${locator}    @attribute
    Log    Text: ${text}
    Log    Location: ${location}
    Log    Size: ${size}
```

---

## Common Element Types

### Android

| Element | Class |
|---------|-------|
| Button | `android.widget.Button` |
| Text | `android.widget.TextView` |
| Input | `android.widget.EditText` |
| Image | `android.widget.ImageView` |
| List | `android.widget.ListView` / `RecyclerView` |
| Checkbox | `android.widget.CheckBox` |
| Switch | `android.widget.Switch` |

### iOS

| Element | Class |
|---------|-------|
| Button | `XCUIElementTypeButton` |
| Text | `XCUIElementTypeStaticText` |
| Input | `XCUIElementTypeTextField` |
| Secure Input | `XCUIElementTypeSecureTextField` |
| Image | `XCUIElementTypeImage` |
| Table | `XCUIElementTypeTable` |
| Cell | `XCUIElementTypeCell` |
| Switch | `XCUIElementTypeSwitch` |
