*** Settings ***
Documentation
...    ============================================================================
...    EXAMPLE 03: iOS TEST - Ví dụ test iOS hoàn chỉnh
...    ============================================================================
...
...    File này là MẪU CHUẨN để viết test cho iOS.
...    Bao gồm xử lý các tình huống đặc thù của iOS:
...    - Permission alerts
...    - iOS keyboard
...    - Swipe gestures
...    - iOS-specific locators
...
...    Author: QA Team
...    ============================================================================

Suite Setup       Setup iOS Test Suite
Suite Teardown    Teardown iOS Test Suite
Test Setup        Setup iOS Test
Test Teardown     Teardown iOS Test

Library           AppiumLibrary
Library           String

Force Tags        ios    example
Default Tags      smoke

*** Variables ***
# ============================================================================
# CẤU HÌNH iOS
# ============================================================================
${APPIUM_SERVER}          http://127.0.0.1:4723
${PLATFORM_NAME}          iOS
${DEVICE_NAME}            iPhone 16 Pro
${PLATFORM_VERSION}       18.6
${BUNDLE_ID}              com.sapo.dev
${AUTOMATION_NAME}        XCUITest

# ============================================================================
# iOS LOCATORS - Sử dụng accessibility_id là best practice
# ============================================================================
# Cách tìm locator iOS:
# 1. Appium Inspector
# 2. Xcode Accessibility Inspector
# 3. WebDriverAgent Inspector (http://localhost:8100/inspector)

# --- Login Page ---
${LOGIN_EMAIL_INPUT}          accessibility_id=emailTextField
${LOGIN_PASSWORD_INPUT}       accessibility_id=passwordTextField
${LOGIN_BUTTON}               accessibility_id=loginButton
${LOGIN_ERROR_MESSAGE}        accessibility_id=errorLabel

# --- Dùng iOS Predicate (cho các trường hợp phức tạp) ---
${LOGIN_BUTTON_PREDICATE}     -ios predicate string:label == "Login" AND type == "XCUIElementTypeButton"
${EMAIL_CONTAINS}             -ios predicate string:label CONTAINS "email"

# --- Dùng iOS Class Chain ---
${FIRST_CELL}                 -ios class chain:**/XCUIElementTypeCell[1]
${NAVIGATION_BAR}             -ios class chain:**/XCUIElementTypeNavigationBar

# --- Home Page ---
${HOME_TAB_BAR}               -ios class chain:**/XCUIElementTypeTabBar
${HOME_WELCOME_TEXT}          accessibility_id=welcomeLabel

# --- iOS System Alerts ---
${ALERT_ALLOW}                accessibility_id=Allow
${ALERT_DONT_ALLOW}           accessibility_id=Don't Allow
${ALERT_OK}                   accessibility_id=OK

# ============================================================================
# TEST DATA
# ============================================================================
${VALID_EMAIL}            testuser@example.com
${VALID_PASSWORD}         Test@123
${TIMEOUT}                30s

*** Test Cases ***
# ============================================================================
# iOS SPECIFIC TESTS
# ============================================================================

TC_iOS_001 - Login Thanh Cong Tren iOS
    [Documentation]
    ...    Mục đích: Verify login flow trên iOS
    ...    Bao gồm xử lý keyboard iOS
    [Tags]    smoke    critical    P0

    Verify Login Page Displayed iOS
    Input Email iOS    ${VALID_EMAIL}
    Input Password iOS    ${VALID_PASSWORD}
    Tap Login Button iOS
    Verify Home Page Displayed iOS

TC_iOS_002 - Xu Ly Permission Alert
    [Documentation]
    ...    Mục đích: Verify xử lý iOS permission popup
    ...    iOS thường hỏi permissions: Notification, Location, Camera...
    [Tags]    ios-specific    permissions    P1

    # Giả sử app hỏi notification permission sau login
    Verify Login Page Displayed iOS
    Input Email iOS    ${VALID_EMAIL}
    Input Password iOS    ${VALID_PASSWORD}
    Tap Login Button iOS

    # Xử lý notification permission nếu xuất hiện
    Handle iOS Permission Alert    Allow

    Verify Home Page Displayed iOS

TC_iOS_003 - Swipe Gestures Tren iOS
    [Documentation]
    ...    Mục đích: Test các swipe gesture đặc trưng iOS
    [Tags]    ios-specific    gestures    P2

    # Swipe left to delete (trong list)
    Swipe Left On Element    ${FIRST_CELL}

    # Swipe right to go back
    Swipe Right To Go Back

    # Pull to refresh
    Pull To Refresh iOS

    # Scroll down
    Scroll Down iOS

TC_iOS_004 - Keyboard Handling Tren iOS
    [Documentation]
    ...    Mục đích: Test xử lý keyboard iOS
    [Tags]    ios-specific    keyboard    P2

    Verify Login Page Displayed iOS

    # Input và hide keyboard bằng nút Done
    Input Email iOS    ${VALID_EMAIL}
    Tap iOS Keyboard Done

    # Input và hide keyboard bằng tap outside
    Input Password iOS    ${VALID_PASSWORD}
    Tap Outside To Hide Keyboard

TC_iOS_005 - Navigation Voi Tab Bar
    [Documentation]
    ...    Mục đích: Test navigation bằng tab bar iOS
    [Tags]    ios-specific    navigation    P2

    # Giả sử đã login và ở home
    Skip    Implement sau khi có home page

    # Tap tab thứ 2
    Tap Tab Bar Item    2

    # Tap tab thứ 3
    Tap Tab Bar Item    3

    # Quay về tab 1
    Tap Tab Bar Item    1

TC_iOS_006 - Long Press Gesture
    [Documentation]
    ...    Mục đích: Test long press gesture trên iOS
    [Tags]    ios-specific    gestures    P2

    Skip    Implement khi có element cần long press

    # Long press để hiện context menu
    Long Press Element iOS    ${SOME_ELEMENT}    2

TC_iOS_007 - Test Voi iOS Predicate Locators
    [Documentation]
    ...    Mục đích: Demo sử dụng iOS Predicate locators
    ...    Dùng khi accessibility_id không available
    [Tags]    ios-specific    locators    P3

    # Tìm button có label "Login"
    Wait Until Element Is Visible    ${LOGIN_BUTTON_PREDICATE}    ${TIMEOUT}

    # Tìm element chứa text "email"
    Wait Until Element Is Visible    ${EMAIL_CONTAINS}    ${TIMEOUT}

    Log    iOS Predicate locators working correctly

TC_iOS_008 - Test Voi iOS Class Chain Locators
    [Documentation]
    ...    Mục đích: Demo sử dụng iOS Class Chain locators
    ...    Dùng khi cần navigate theo hierarchy
    [Tags]    ios-specific    locators    P3

    # Tìm cell đầu tiên trong table
    ${status}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${FIRST_CELL}    ${TIMEOUT}

    Log    iOS Class Chain locator status: ${status}

*** Keywords ***
# ============================================================================
# SETUP / TEARDOWN
# ============================================================================

Setup iOS Test Suite
    [Documentation]    Setup cho iOS test suite
    Log    ========== iOS TEST SUITE STARTED ==========
    Log    Device: ${DEVICE_NAME}
    Log    iOS Version: ${PLATFORM_VERSION}

Teardown iOS Test Suite
    [Documentation]    Teardown cho iOS test suite
    Close All Applications
    Log    ========== iOS TEST SUITE ENDED ==========

Setup iOS Test
    [Documentation]    Setup cho mỗi test
    Open iOS Application
    Handle Initial Permissions

Teardown iOS Test
    [Documentation]    Teardown cho mỗi test
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Application

# ============================================================================
# APPLICATION KEYWORDS
# ============================================================================

Open iOS Application
    [Documentation]    Mở app trên iOS
    Open Application    ${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    bundleId=${BUNDLE_ID}
    ...    automationName=${AUTOMATION_NAME}
    ...    noReset=true
    ...    newCommandTimeout=300

Handle Initial Permissions
    [Documentation]    Xử lý các permission popups khi mở app lần đầu
    Sleep    2s    Wait for app to load

    # Thử handle notification permission
    ${status}=    Run Keyword And Return Status
    ...    Handle iOS Permission Alert    Allow
    Log    Initial permission handled: ${status}

# ============================================================================
# LOGIN PAGE KEYWORDS (iOS)
# ============================================================================

Verify Login Page Displayed iOS
    [Documentation]    Verify Login page trên iOS
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    ${TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}    ${TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    ${TIMEOUT}

Input Email iOS
    [Documentation]    Nhập email trên iOS
    [Arguments]    ${email}
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    ${TIMEOUT}
    Clear Text    ${LOGIN_EMAIL_INPUT}
    Input Text    ${LOGIN_EMAIL_INPUT}    ${email}

Input Password iOS
    [Documentation]    Nhập password trên iOS
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}    ${TIMEOUT}
    Clear Text    ${LOGIN_PASSWORD_INPUT}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Tap Login Button iOS
    [Documentation]    Tap nút Login trên iOS
    Hide Keyboard If Visible
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    ${TIMEOUT}
    Click Element    ${LOGIN_BUTTON}

Verify Home Page Displayed iOS
    [Documentation]    Verify Home page trên iOS
    Wait Until Element Is Visible    ${HOME_WELCOME_TEXT}    ${TIMEOUT}

# ============================================================================
# iOS SPECIFIC KEYWORDS
# ============================================================================

Handle iOS Permission Alert
    [Documentation]    Xử lý iOS permission alert
    [Arguments]    ${action}=Allow
    ${alert_visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    accessibility_id=${action}    5s
    Run Keyword If    ${alert_visible}
    ...    Click Element    accessibility_id=${action}

Tap iOS Keyboard Done
    [Documentation]    Tap nút Done trên iOS keyboard
    ${status}=    Run Keyword And Return Status
    ...    Click Element    accessibility_id=Done
    Run Keyword Unless    ${status}
    ...    Hide Keyboard    key_name=Done

Tap Outside To Hide Keyboard
    [Documentation]    Tap outside để hide keyboard
    # Tap vào vùng trống trên màn hình
    Click A Point    100    100

Hide Keyboard If Visible
    [Documentation]    Hide keyboard nếu đang hiện
    ${status}=    Run Keyword And Return Status    Hide Keyboard
    Run Keyword Unless    ${status}    Log    Keyboard not visible

Swipe Left On Element
    [Documentation]    Swipe left trên element (delete action)
    [Arguments]    ${locator}
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    ${start_x}=    Evaluate    ${location['x']} + ${size['width']} - 10
    ${end_x}=    Evaluate    ${location['x']} + 10
    ${y}=    Evaluate    ${location['y']} + ${size['height']} / 2
    Swipe    ${start_x}    ${y}    ${end_x}    ${y}    500

Swipe Right To Go Back
    [Documentation]    Swipe từ trái sang phải để back (iOS gesture)
    Swipe By Percent    5    50    80    50    300

Pull To Refresh iOS
    [Documentation]    Pull to refresh trên iOS
    Swipe By Percent    50    30    50    80    500

Scroll Down iOS
    [Documentation]    Scroll xuống trên iOS
    Swipe By Percent    50    80    50    30    500

Long Press Element iOS
    [Documentation]    Long press trên element
    [Arguments]    ${locator}    ${duration}=2
    Long Press    ${locator}    ${duration}

Tap Tab Bar Item
    [Documentation]    Tap item trong tab bar theo index
    [Arguments]    ${index}
    ${tab_locator}=    Set Variable    -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[${index}]
    Wait Until Element Is Visible    ${tab_locator}    ${TIMEOUT}
    Click Element    ${tab_locator}

# ============================================================================
# iOS LOCATOR HELPERS
# ============================================================================

Find By iOS Predicate
    [Documentation]    Tìm element bằng iOS predicate
    [Arguments]    ${predicate}
    ${locator}=    Set Variable    -ios predicate string:${predicate}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    RETURN    ${locator}

Find By iOS Class Chain
    [Documentation]    Tìm element bằng iOS class chain
    [Arguments]    ${class_chain}
    ${locator}=    Set Variable    -ios class chain:${class_chain}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    RETURN    ${locator}

Find Button By Label
    [Documentation]    Tìm button theo label
    [Arguments]    ${label}
    ${locator}=    Set Variable    -ios predicate string:label == "${label}" AND type == "XCUIElementTypeButton"
    RETURN    ${locator}

Find Text Contains
    [Documentation]    Tìm element chứa text
    [Arguments]    ${text}
    ${locator}=    Set Variable    -ios predicate string:label CONTAINS "${text}"
    RETURN    ${locator}
