*** Settings ***
Documentation
...    ============================================================================
...    EXAMPLE 02: LOGIN TEST - Ví dụ test Login hoàn chỉnh
...    ============================================================================
...
...    File này là MẪU CHUẨN để viết test Login.
...    Copy file này và chỉnh sửa theo app của bạn.
...
...    Quy trình:
...    1. Copy file này vào tests/android/ hoặc tests/ios/
...    2. Đổi tên file: android_login_tests.robot
...    3. Cập nhật locators theo app của bạn
...    4. Chạy test
...
...    Author: QA Team
...    ============================================================================

Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test

Library           AppiumLibrary
Library           String

Force Tags        android    login
Default Tags      smoke

*** Variables ***
# ============================================================================
# CẤU HÌNH APPIUM - Thay đổi theo thiết bị của bạn
# ============================================================================
${APPIUM_SERVER}          http://127.0.0.1:4723
${PLATFORM_NAME}          Android
${DEVICE_NAME}            Android Emulator
${PLATFORM_VERSION}       14
${APP_PACKAGE}            com.sapo.dev
${APP_ACTIVITY}           .MainActivity
${AUTOMATION_NAME}        UiAutomator2

# ============================================================================
# LOCATORS - Thay đổi theo app của bạn
# ============================================================================
# Cách tìm locator:
# 1. Dùng Appium Inspector
# 2. Dùng ADB: adb shell uiautomator dump
# 3. Dùng Android Studio Layout Inspector

${LOGIN_EMAIL_INPUT}          id=${APP_PACKAGE}:id/edt_email
${LOGIN_PASSWORD_INPUT}       id=${APP_PACKAGE}:id/edt_password
${LOGIN_BUTTON}               id=${APP_PACKAGE}:id/btn_login
${LOGIN_ERROR_MESSAGE}        id=${APP_PACKAGE}:id/tv_error
${LOGIN_FORGOT_PASSWORD}      id=${APP_PACKAGE}:id/tv_forgot_password
${LOGIN_REGISTER_LINK}        id=${APP_PACKAGE}:id/tv_register
${HOME_WELCOME_TEXT}          id=${APP_PACKAGE}:id/tv_welcome
${LOADING_INDICATOR}          id=${APP_PACKAGE}:id/progress_bar

# ============================================================================
# TEST DATA - Thay đổi theo hệ thống của bạn
# ============================================================================
${VALID_EMAIL}            testuser@example.com
${VALID_PASSWORD}         Test@123

${INVALID_EMAIL}          notexist@example.com
${INVALID_PASSWORD}       WrongPassword123

${EMPTY}                  ${EMPTY}

# Error messages - Thay đổi theo app của bạn
${ERROR_INVALID_CREDENTIALS}    Email hoặc mật khẩu không đúng
${ERROR_EMPTY_EMAIL}            Vui lòng nhập email
${ERROR_EMPTY_PASSWORD}         Vui lòng nhập mật khẩu
${ERROR_INVALID_EMAIL_FORMAT}   Email không hợp lệ

# ============================================================================
# TIMEOUTS
# ============================================================================
${TIMEOUT}                30s
${SHORT_TIMEOUT}          10s

*** Test Cases ***
# ============================================================================
# SMOKE TESTS - Chạy mỗi build
# ============================================================================

TC_LOGIN_001 - Login Thanh Cong Voi Tai Khoan Hop Le
    [Documentation]
    ...    Mục đích: Verify user có thể login thành công
    ...    Precondition: User đã có tài khoản hợp lệ
    ...    Steps:
    ...        1. Mở app
    ...        2. Nhập email hợp lệ
    ...        3. Nhập password hợp lệ
    ...        4. Click Login
    ...    Expected: User được chuyển đến Home page
    [Tags]    smoke    critical    positive    P0

    # Step 1: Verify đang ở Login page
    Verify Login Page Displayed

    # Step 2-3: Nhập thông tin đăng nhập
    Input Login Credentials    ${VALID_EMAIL}    ${VALID_PASSWORD}

    # Step 4: Click Login
    Click Login Button

    # Verify: Chuyển đến Home page
    Verify Home Page Displayed

# ============================================================================
# NEGATIVE TESTS - Test các trường hợp lỗi
# ============================================================================

TC_LOGIN_002 - Login That Bai Voi Email Sai
    [Documentation]
    ...    Mục đích: Verify error message khi email không tồn tại
    ...    Expected: Hiển thị thông báo lỗi
    [Tags]    regression    negative    P1

    Verify Login Page Displayed
    Input Login Credentials    ${INVALID_EMAIL}    ${VALID_PASSWORD}
    Click Login Button
    Verify Login Error Message    ${ERROR_INVALID_CREDENTIALS}

TC_LOGIN_003 - Login That Bai Voi Password Sai
    [Documentation]
    ...    Mục đích: Verify error message khi password sai
    ...    Expected: Hiển thị thông báo lỗi
    [Tags]    regression    negative    P1

    Verify Login Page Displayed
    Input Login Credentials    ${VALID_EMAIL}    ${INVALID_PASSWORD}
    Click Login Button
    Verify Login Error Message    ${ERROR_INVALID_CREDENTIALS}

TC_LOGIN_004 - Login Voi Email Trong
    [Documentation]
    ...    Mục đích: Verify validation khi để trống email
    ...    Expected: Hiển thị thông báo yêu cầu nhập email
    [Tags]    regression    negative    validation    P2

    Verify Login Page Displayed
    Input Text To Field    ${LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}
    Click Login Button
    Verify Login Error Message    ${ERROR_EMPTY_EMAIL}

TC_LOGIN_005 - Login Voi Password Trong
    [Documentation]
    ...    Mục đích: Verify validation khi để trống password
    ...    Expected: Hiển thị thông báo yêu cầu nhập password
    [Tags]    regression    negative    validation    P2

    Verify Login Page Displayed
    Input Text To Field    ${LOGIN_EMAIL_INPUT}    ${VALID_EMAIL}
    Click Login Button
    Verify Login Error Message    ${ERROR_EMPTY_PASSWORD}

TC_LOGIN_006 - Login Voi Ca Hai Truong Trong
    [Documentation]
    ...    Mục đích: Verify validation khi cả 2 trường đều trống
    [Tags]    regression    negative    validation    P2

    Verify Login Page Displayed
    Click Login Button
    Verify Login Error Message    ${ERROR_EMPTY_EMAIL}

# ============================================================================
# VALIDATION TESTS - Test định dạng dữ liệu
# ============================================================================

TC_LOGIN_007 - Login Voi Email Sai Dinh Dang
    [Documentation]
    ...    Mục đích: Verify validation email format
    ...    Test data: email không có @, không có domain
    [Tags]    regression    validation    P2

    Verify Login Page Displayed

    # Test email không có @
    Input Login Credentials    invalidemail    ${VALID_PASSWORD}
    Click Login Button
    Verify Login Error Message    ${ERROR_INVALID_EMAIL_FORMAT}

TC_LOGIN_008 - Login Voi Password Qua Ngan
    [Documentation]
    ...    Mục đích: Verify validation password length
    [Tags]    regression    validation    P2
    [Setup]    Log    Skip nếu app không có validation password length
    Skip    Implement theo yêu cầu app cụ thể

# ============================================================================
# UI TESTS - Test giao diện
# ============================================================================

TC_LOGIN_009 - Verify Cac Element Tren Login Page
    [Documentation]
    ...    Mục đích: Verify tất cả UI elements hiển thị đúng
    [Tags]    ui    smoke    P1

    Verify Login Page Displayed
    Element Should Be Visible    ${LOGIN_EMAIL_INPUT}
    Element Should Be Visible    ${LOGIN_PASSWORD_INPUT}
    Element Should Be Visible    ${LOGIN_BUTTON}
    Element Should Be Visible    ${LOGIN_FORGOT_PASSWORD}
    Element Should Be Visible    ${LOGIN_REGISTER_LINK}

TC_LOGIN_010 - Verify Chuyen Sang Trang Quen Mat Khau
    [Documentation]
    ...    Mục đích: Verify link Forgot Password hoạt động
    [Tags]    regression    navigation    P2

    Verify Login Page Displayed
    Click Element    ${LOGIN_FORGOT_PASSWORD}
    # Thêm verification cho Forgot Password page
    Sleep    2s    Wait for page transition

TC_LOGIN_011 - Verify Chuyen Sang Trang Dang Ky
    [Documentation]
    ...    Mục đích: Verify link Register hoạt động
    [Tags]    regression    navigation    P2

    Verify Login Page Displayed
    Click Element    ${LOGIN_REGISTER_LINK}
    # Thêm verification cho Register page
    Sleep    2s    Wait for page transition

# ============================================================================
# SECURITY TESTS - Test bảo mật
# ============================================================================

TC_LOGIN_012 - Password Field Hien Thi Dang Masked
    [Documentation]
    ...    Mục đích: Verify password được ẩn khi nhập
    [Tags]    security    regression    P1

    Verify Login Page Displayed
    Input Text To Field    ${LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}

    # Verify password bị mask (kiểm tra attribute hoặc class)
    ${password_type}=    Get Element Attribute    ${LOGIN_PASSWORD_INPUT}    password
    Should Be True    ${password_type}    Password field should be masked

*** Keywords ***
# ============================================================================
# SETUP / TEARDOWN KEYWORDS
# ============================================================================

Setup Test Suite
    [Documentation]    Chạy 1 lần khi bắt đầu test suite
    Log    ========== BẮT ĐẦU TEST SUITE ==========
    Log    Platform: ${PLATFORM_NAME}
    Log    Device: ${DEVICE_NAME}

Teardown Test Suite
    [Documentation]    Chạy 1 lần khi kết thúc test suite
    Close All Applications
    Log    ========== KẾT THÚC TEST SUITE ==========

Setup Test
    [Documentation]    Chạy trước mỗi test case
    Open Test Application
    Wait For App Ready

Teardown Test
    [Documentation]    Chạy sau mỗi test case
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Application

# ============================================================================
# APPLICATION KEYWORDS
# ============================================================================

Open Test Application
    [Documentation]    Mở ứng dụng trên thiết bị
    Open Application    ${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    noReset=true
    ...    newCommandTimeout=300

Wait For App Ready
    [Documentation]    Đợi app load xong
    Sleep    3s    Wait for app to fully load
    # Hoặc đợi element cụ thể:
    # Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    ${TIMEOUT}

# ============================================================================
# LOGIN PAGE KEYWORDS
# ============================================================================

Verify Login Page Displayed
    [Documentation]    Verify đang ở Login page
    Wait Until Element Is Visible    ${LOGIN_EMAIL_INPUT}    ${TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}    ${TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    ${TIMEOUT}

Input Login Credentials
    [Documentation]    Nhập email và password
    [Arguments]    ${email}    ${password}
    Input Text To Field    ${LOGIN_EMAIL_INPUT}    ${email}
    Input Text To Field    ${LOGIN_PASSWORD_INPUT}    ${password}
    Hide Keyboard

Input Text To Field
    [Documentation]    Nhập text vào field
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Clear Text    ${locator}
    Input Text    ${locator}    ${text}

Click Login Button
    [Documentation]    Click nút Login
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    ${TIMEOUT}
    Click Element    ${LOGIN_BUTTON}
    Wait For Loading Complete

Wait For Loading Complete
    [Documentation]    Đợi loading indicator biến mất
    ${status}=    Run Keyword And Return Status
    ...    Wait Until Element Is Not Visible    ${LOADING_INDICATOR}    ${TIMEOUT}
    Run Keyword Unless    ${status}    Log    Loading indicator not found or still visible    WARN

Verify Login Error Message
    [Documentation]    Verify error message
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${LOGIN_ERROR_MESSAGE}    ${TIMEOUT}
    ${actual}=    Get Text    ${LOGIN_ERROR_MESSAGE}
    Should Contain    ${actual}    ${expected_message}

# ============================================================================
# HOME PAGE KEYWORDS
# ============================================================================

Verify Home Page Displayed
    [Documentation]    Verify đã login thành công và ở Home page
    Wait Until Element Is Visible    ${HOME_WELCOME_TEXT}    ${TIMEOUT}
    Log    Login successful - Home page displayed

# ============================================================================
# UTILITY KEYWORDS
# ============================================================================

Hide Keyboard
    [Documentation]    Ẩn keyboard nếu đang hiện
    ${status}=    Run Keyword And Return Status    Hide Keyboard
    Run Keyword Unless    ${status}    Log    Keyboard not visible    DEBUG

Element Should Be Visible
    [Documentation]    Kiểm tra element hiển thị
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    ${SHORT_TIMEOUT}
