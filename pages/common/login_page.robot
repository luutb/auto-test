*** Settings ***
Documentation     Login Page - Common login actions (platform independent)
Resource          base_page.robot

*** Keywords ***
# ==============================================================================
# LOGIN PAGE ACTIONS
# ==============================================================================

Input Email
    [Documentation]    Enter email address on login page
    [Arguments]    ${email}    ${email_locator}
    Wait And Input Text    ${email_locator}    ${email}

Input Password
    [Documentation]    Enter password on login page
    [Arguments]    ${password}    ${password_locator}
    Wait And Input Text    ${password_locator}    ${password}

Click Login Button
    [Documentation]    Click the login button
    [Arguments]    ${login_button_locator}
    Wait And Click Element    ${login_button_locator}

Perform Login
    [Documentation]    Complete login flow with credentials
    [Arguments]    ${email}    ${password}    ${email_locator}    ${password_locator}    ${login_button_locator}
    Input Email    ${email}    ${email_locator}
    Input Password    ${password}    ${password_locator}
    Hide Keyboard If Visible
    Click Login Button    ${login_button_locator}

Verify Login Page Displayed
    [Documentation]    Verify login page elements are visible
    [Arguments]    ${email_locator}    ${password_locator}    ${login_button_locator}
    Wait For Element Visible    ${email_locator}
    Wait For Element Visible    ${password_locator}
    Wait For Element Visible    ${login_button_locator}

Verify Login Error Message
    [Documentation]    Verify error message is displayed
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}
    Run Keyword If    '${expected_message}' != '${EMPTY}'
    ...    Verify Element Text    ${error_locator}    ${expected_message}

Click Forgot Password
    [Documentation]    Click forgot password link
    [Arguments]    ${forgot_password_locator}
    Wait And Click Element    ${forgot_password_locator}

Click Register Link
    [Documentation]    Click register link
    [Arguments]    ${register_locator}
    Wait And Click Element    ${register_locator}

Toggle Remember Me
    [Documentation]    Toggle remember me checkbox
    [Arguments]    ${remember_checkbox_locator}
    Wait And Click Element    ${remember_checkbox_locator}

Clear Login Fields
    [Documentation]    Clear email and password fields
    [Arguments]    ${email_locator}    ${password_locator}
    Clear Text    ${email_locator}
    Clear Text    ${password_locator}
