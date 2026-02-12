*** Settings ***
Documentation     Android Login Page - Android specific login implementation
Resource          ../common/login_page.robot
Resource          ../../resources/keywords/android_keywords.robot
Resource          ../../resources/locators/android_locators.robot

*** Keywords ***
# ==============================================================================
# ANDROID LOGIN PAGE
# ==============================================================================

[Android] Verify Login Page Displayed
    [Documentation]    Verify Android login page is displayed
    Verify Login Page Displayed
    ...    ${LOGIN_EMAIL_INPUT}
    ...    ${LOGIN_PASSWORD_INPUT}
    ...    ${LOGIN_BUTTON}

[Android] Input Email
    [Documentation]    Enter email on Android login page
    [Arguments]    ${email}
    Input Email    ${email}    ${LOGIN_EMAIL_INPUT}

[Android] Input Password
    [Documentation]    Enter password on Android login page
    [Arguments]    ${password}
    Input Password    ${password}    ${LOGIN_PASSWORD_INPUT}

[Android] Click Login Button
    [Documentation]    Click login button on Android
    Click Login Button    ${LOGIN_BUTTON}

[Android] Perform Login
    [Documentation]    Complete login flow on Android
    [Arguments]    ${email}    ${password}
    Perform Login
    ...    ${email}
    ...    ${password}
    ...    ${LOGIN_EMAIL_INPUT}
    ...    ${LOGIN_PASSWORD_INPUT}
    ...    ${LOGIN_BUTTON}

[Android] Verify Login Error
    [Documentation]    Verify login error message on Android
    [Arguments]    ${expected_message}=${EMPTY}
    Verify Login Error Message    ${LOGIN_ERROR_MESSAGE}    ${expected_message}

[Android] Click Forgot Password
    [Documentation]    Click forgot password on Android
    Click Forgot Password    ${LOGIN_FORGOT_PASSWORD_LINK}

[Android] Click Register
    [Documentation]    Click register link on Android
    Click Register Link    ${LOGIN_REGISTER_LINK}

[Android] Toggle Remember Me
    [Documentation]    Toggle remember me checkbox on Android
    Toggle Remember Me    ${LOGIN_REMEMBER_CHECKBOX}

[Android] Clear Login Fields
    [Documentation]    Clear login fields on Android
    Clear Login Fields    ${LOGIN_EMAIL_INPUT}    ${LOGIN_PASSWORD_INPUT}

[Android] Dismiss Keyboard And Login
    [Documentation]    Hide keyboard and click login
    Press Android Back Button
    [Android] Click Login Button

[Android] Login With Credentials
    [Documentation]    High-level login keyword for Android
    [Arguments]    ${email}    ${password}
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${email}    ${password}
