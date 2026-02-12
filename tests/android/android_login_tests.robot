*** Settings ***
Documentation     Android Login Test Suite
...               Test cases for login functionality on Android platform
Library           String
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test
Resource          ../common/test_setup.robot
Resource          ../../pages/android/android_login_page.robot
Resource          ../../pages/android/android_home_page.robot

Force Tags        android    login
Default Tags      smoke

*** Variables ***
${PLATFORM}               android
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
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [Android] Verify Home Page Displayed

TC002 - Login With Remember Me Enabled
    [Documentation]    Verify login with remember me checkbox enabled
    [Tags]    regression    positive
    [Android] Verify Login Page Displayed
    [Android] Toggle Remember Me
    [Android] Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    [Android] Verify Home Page Displayed

# ==============================================================================
# NEGATIVE TEST CASES
# ==============================================================================

TC003 - Login With Invalid Email
    [Documentation]    Verify error message when logging in with invalid email
    [Tags]    regression    negative
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${INVALID_EMAIL}    ${VALID_PASSWORD}
    [Android] Verify Login Error

TC004 - Login With Invalid Password
    [Documentation]    Verify error message when logging in with invalid password
    [Tags]    regression    negative
    [Android] Verify Login Page Displayed
    [Android] Perform Login    ${VALID_EMAIL}    ${INVALID_PASSWORD}
    [Android] Verify Login Error

TC005 - Login With Empty Email
    [Documentation]    Verify error when attempting login without email
    [Tags]    regression    negative
    [Android] Verify Login Page Displayed
    [Android] Input Password    ${VALID_PASSWORD}
    [Android] Click Login Button
    [Android] Verify Login Error

TC006 - Login With Empty Password
    [Documentation]    Verify error when attempting login without password
    [Tags]    regression    negative
    [Android] Verify Login Page Displayed
    [Android] Input Email    ${VALID_EMAIL}
    [Android] Click Login Button
    [Android] Verify Login Error

TC007 - Login With Empty Credentials
    [Documentation]    Verify error when attempting login without any credentials
    [Tags]    regression    negative
    [Android] Verify Login Page Displayed
    [Android] Click Login Button
    [Android] Verify Login Error

# ==============================================================================
# UI TEST CASES
# ==============================================================================

TC008 - Verify Login Page UI Elements
    [Documentation]    Verify all UI elements are present on login page
    [Tags]    ui    smoke
    [Android] Verify Login Page Displayed
    Wait For Element Visible    ${LOGIN_LOGO}
    Wait For Element Visible    ${LOGIN_FORGOT_PASSWORD_LINK}
    Wait For Element Visible    ${LOGIN_REGISTER_LINK}

TC009 - Navigate To Forgot Password
    [Documentation]    Verify navigation to forgot password screen
    [Tags]    regression    navigation
    [Android] Verify Login Page Displayed
    [Android] Click Forgot Password
    # Add verification for forgot password page

TC010 - Navigate To Registration
    [Documentation]    Verify navigation to registration screen
    [Tags]    regression    navigation
    [Android] Verify Login Page Displayed
    [Android] Click Register
    # Add verification for registration page

# ==============================================================================
# FIELD VALIDATION TEST CASES
# ==============================================================================

TC011 - Clear Login Fields
    [Documentation]    Verify login fields can be cleared
    [Tags]    regression
    [Android] Verify Login Page Displayed
    [Android] Input Email    ${VALID_EMAIL}
    [Android] Input Password    ${VALID_PASSWORD}
    [Android] Clear Login Fields
    # Verify fields are empty

TC012 - Login Field Max Length
    [Documentation]    Verify login fields handle maximum length input
    [Tags]    regression    boundary
    ${long_email}=    String.Generate Random String    256    [LETTERS]
    [Android] Verify Login Page Displayed
    [Android] Input Email    ${long_email}@test.com
    # Verify field behavior with long input
