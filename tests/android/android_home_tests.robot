*** Settings ***
Documentation     Android Home Page Test Suite
...               Test cases for home page functionality on Android platform
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup And Login
Test Teardown     Teardown Test
Resource          ../common/test_setup.robot
Resource          ../../pages/android/android_login_page.robot
Resource          ../../pages/android/android_home_page.robot

Force Tags        android    home
Default Tags      regression

*** Variables ***
${PLATFORM}               android
${VALID_EMAIL}            testuser@example.com
${VALID_PASSWORD}         Test@123

*** Keywords ***
Setup And Login
    [Documentation]    Setup test and perform login
    Setup Test
    [Android] Login With Credentials    ${VALID_EMAIL}    ${VALID_PASSWORD}

*** Test Cases ***
# ==============================================================================
# HOME PAGE TEST CASES
# ==============================================================================

TC001 - Verify Home Page Elements
    [Documentation]    Verify all home page elements are displayed
    [Tags]    smoke    ui
    [Android] Verify Home Page Displayed
    Wait For Element Visible    ${HOME_SEARCH_BAR}
    Wait For Element Visible    ${HOME_NOTIFICATION_ICON}
    Wait For Element Visible    ${HOME_PROFILE_ICON}

TC002 - Search Product
    [Documentation]    Verify product search functionality
    [Tags]    regression    search
    [Android] Verify Home Page Displayed
    [Android] Search Product    Test Product
    # Verify search results

TC003 - Open Side Menu
    [Documentation]    Verify side menu can be opened
    [Tags]    regression    navigation
    [Android] Verify Home Page Displayed
    [Android] Open Menu
    # Verify menu is displayed

TC004 - Navigate To Notifications
    [Documentation]    Verify navigation to notifications screen
    [Tags]    regression    navigation
    [Android] Verify Home Page Displayed
    [Android] Open Notifications
    # Verify notifications page

TC005 - Navigate To Profile
    [Documentation]    Verify navigation to profile screen
    [Tags]    regression    navigation
    [Android] Verify Home Page Displayed
    [Android] Open Profile
    # Verify profile page

TC006 - Pull To Refresh Home Page
    [Documentation]    Verify pull to refresh functionality
    [Tags]    regression
    [Android] Verify Home Page Displayed
    [Android] Refresh Home Page
    [Android] Verify Home Page Displayed

TC007 - Select Product From List
    [Documentation]    Verify user can select a product
    [Tags]    regression    product
    [Android] Verify Home Page Displayed
    [Android] Scroll To Products
    [Android] Select First Product
    # Verify product detail page

# ==============================================================================
# NAVIGATION BAR TEST CASES
# ==============================================================================

TC008 - Navigate Using Bottom Tab - Home
    [Documentation]    Verify home tab navigation
    [Tags]    regression    navigation
    [Android] Navigate To Search
    [Android] Navigate To Home
    [Android] Verify Home Page Displayed

TC009 - Navigate Using Bottom Tab - Cart
    [Documentation]    Verify cart tab navigation
    [Tags]    regression    navigation
    [Android] Verify Home Page Displayed
    [Android] Navigate To Cart
    # Verify cart page

TC010 - Navigate Using Bottom Tab - Profile
    [Documentation]    Verify profile tab navigation
    [Tags]    regression    navigation
    [Android] Verify Home Page Displayed
    [Android] Navigate To Profile
    # Verify profile page

TC011 - Back Button From Home
    [Documentation]    Verify back button behavior on home page
    [Tags]    regression    android-specific
    [Android] Verify Home Page Displayed
    [Android] Go Back From Home
    # Verify expected behavior (exit confirmation or minimize)
