*** Settings ***
Documentation     iOS Login Page - iOS specific login implementation
Resource          ../common/login_page.robot
Resource          ../../resources/keywords/ios_keywords.robot
Resource          ../../resources/locators/ios_locators.robot

*** Keywords ***
# ==============================================================================
# iOS LOGIN PAGE
# ==============================================================================

[iOS] Verify Login Page Displayed
    [Documentation]    Verify iOS login page is displayed
    Verify Login Page Displayed
    ...    ${LOGIN_EMAIL_INPUT}
    ...    ${LOGIN_PASSWORD_INPUT}
    ...    ${LOGIN_BUTTON}

[iOS] Input Email
    [Documentation]    Enter email on iOS login page
    [Arguments]    ${email}
    Input Email    ${email}    ${LOGIN_EMAIL_INPUT}

[iOS] Input Password
    [Documentation]    Enter password on iOS login page
    [Arguments]    ${password}
    Input Password    ${password}    ${LOGIN_PASSWORD_INPUT}

[iOS] Click Login Button
    [Documentation]    Click login button on iOS
    Click Login Button    ${LOGIN_BUTTON}

[iOS] Perform Login
    [Documentation]    Complete login flow on iOS
    [Arguments]    ${email}    ${password}
    Perform Login
    ...    ${email}
    ...    ${password}
    ...    ${LOGIN_EMAIL_INPUT}
    ...    ${LOGIN_PASSWORD_INPUT}
    ...    ${LOGIN_BUTTON}

[iOS] Verify Login Error
    [Documentation]    Verify login error message on iOS
    [Arguments]    ${expected_message}=${EMPTY}
    Verify Login Error Message    ${LOGIN_ERROR_MESSAGE}    ${expected_message}

[iOS] Click Forgot Password
    [Documentation]    Click forgot password on iOS
    Click Forgot Password    ${LOGIN_FORGOT_PASSWORD_LINK}

[iOS] Click Register
    [Documentation]    Click register link on iOS
    Click Register Link    ${LOGIN_REGISTER_LINK}

[iOS] Toggle Remember Me
    [Documentation]    Toggle remember me checkbox on iOS
    Toggle Remember Me    ${LOGIN_REMEMBER_CHECKBOX}

[iOS] Clear Login Fields
    [Documentation]    Clear login fields on iOS
    Clear Login Fields    ${LOGIN_EMAIL_INPUT}    ${LOGIN_PASSWORD_INPUT}

[iOS] Dismiss Keyboard And Login
    [Documentation]    Hide keyboard and click login
    Hide iOS Keyboard
    [iOS] Click Login Button

[iOS] Login With Credentials
    [Documentation]    High-level login keyword for iOS
    [Arguments]    ${email}    ${password}
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${email}    ${password}

[iOS] Handle Login Alert If Present
    [Documentation]    Handle any alert that appears during login
    ${status}=    Run Keyword And Return Status
    ...    Wait For Element Visible    ${COMMON_ALERT_DIALOG}    3s
    Run Keyword If    ${status}    Accept iOS Alert
