*** Settings ***
Documentation     iOS Login Test Suite
...               Test cases for login functionality on iOS platform
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test
Resource          ../common/test_setup.robot
Resource          ../../pages/ios/ios_login_page.robot
Resource          ../../pages/ios/ios_home_page.robot

Force Tags        ios    login
Default Tags      smoke

*** Variables ***
${PLATFORM}               ios
${VALID_EMAIL}            testuser@example.com
${VALID_PASSWORD}         Test@123
${INVALID_EMAIL}          invalid@test.com
${INVALID_PASSWORD}       wrongpass
${EMPTY_STRING}           ${EMPTY}

*** Test Cases ***
# ==============================================================================
# POSITIVE TEST CASES
# ==============================================================================

TC001 - Login With Valid Credentials
    [Documentation]    Verify user can login with valid email and password
    [Tags]    smoke    critical    positive
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [iOS] Verify Home Page Displayed

TC002 - Login With Remember Me Enabled
    [Documentation]    Verify login with remember me checkbox enabled
    [Tags]    regression    positive
    [iOS] Verify Login Page Displayed
    [iOS] Toggle Remember Me
    [iOS] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [iOS] Verify Home Page Displayed

# ==============================================================================
# NEGATIVE TEST CASES
# ==============================================================================

TC003 - Login With Invalid Email
    [Documentation]    Verify error message when logging in with invalid email
    [Tags]    regression    negative
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${INVALID_EMAIL}    ${VALID_PASSWORD}
    [iOS] Verify Login Error

TC004 - Login With Invalid Password
    [Documentation]    Verify error message when logging in with invalid password
    [Tags]    regression    negative
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${VALID_EMAIL}    ${INVALID_PASSWORD}
    [iOS] Verify Login Error

TC005 - Login With Empty Email
    [Documentation]    Verify error when attempting login without email
    [Tags]    regression    negative
    [iOS] Verify Login Page Displayed
    [iOS] Input Password    ${VALID_PASSWORD}
    [iOS] Click Login Button
    [iOS] Verify Login Error

TC006 - Login With Empty Password
    [Documentation]    Verify error when attempting login without password
    [Tags]    regression    negative
    [iOS] Verify Login Page Displayed
    [iOS] Input Email    ${VALID_EMAIL}
    [iOS] Click Login Button
    [iOS] Verify Login Error

TC007 - Login With Empty Credentials
    [Documentation]    Verify error when attempting login without any credentials
    [Tags]    regression    negative
    [iOS] Verify Login Page Displayed
    [iOS] Click Login Button
    [iOS] Verify Login Error

# ==============================================================================
# UI TEST CASES
# ==============================================================================

TC008 - Verify Login Page UI Elements
    [Documentation]    Verify all UI elements are present on login page
    [Tags]    ui    smoke
    [iOS] Verify Login Page Displayed
    Wait For Element Visible    ${LOGIN_LOGO}
    Wait For Element Visible    ${LOGIN_FORGOT_PASSWORD_LINK}
    Wait For Element Visible    ${LOGIN_REGISTER_LINK}

TC009 - Navigate To Forgot Password
    [Documentation]    Verify navigation to forgot password screen
    [Tags]    regression    navigation
    [iOS] Verify Login Page Displayed
    [iOS] Click Forgot Password
    # Add verification for forgot password page

TC010 - Navigate To Registration
    [Documentation]    Verify navigation to registration screen
    [Tags]    regression    navigation
    [iOS] Verify Login Page Displayed
    [iOS] Click Register
    # Add verification for registration page

# ==============================================================================
# iOS SPECIFIC TEST CASES
# ==============================================================================

TC011 - Handle iOS Keyboard Done
    [Documentation]    Verify iOS keyboard can be dismissed with Done button
    [Tags]    ios-specific
    [iOS] Verify Login Page Displayed
    [iOS] Input Email    ${VALID_EMAIL}
    Hide iOS Keyboard

TC012 - Login With Alert Handling
    [Documentation]    Verify login handles iOS alerts properly
    [Tags]    regression    ios-specific
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [iOS] Handle Login Alert If Present
    [iOS] Verify Home Page Displayed

TC013 - Swipe Back From Home
    [Documentation]    Verify swipe back gesture works after login
    [Tags]    regression    ios-specific
    [iOS] Verify Login Page Displayed
    [iOS] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [iOS] Verify Home Page Displayed
    [iOS] Swipe Back
