*** Settings ***
Documentation     iOS Home Page Test Suite
...               Test cases for home page functionality on iOS platform
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup And Login
Test Teardown     Teardown Test
Resource          ../common/test_setup.robot
Resource          ../../pages/ios/ios_login_page.robot
Resource          ../../pages/ios/ios_home_page.robot

Force Tags        ios    home
Default Tags      regression

*** Variables ***
${PLATFORM}               ios
${VALID_EMAIL}            testuser@example.com
${VALID_PASSWORD}         Test@123

*** Keywords ***
Setup And Login
    [Documentation]    Setup test and perform login
    Setup Test
    [iOS] Login With Credentials    ${VALID_EMAIL}    ${VALID_PASSWORD}

*** Test Cases ***
# ==============================================================================
# HOME PAGE TEST CASES
# ==============================================================================

TC001 - Verify Home Page Elements
    [Documentation]    Verify all home page elements are displayed
    [Tags]    smoke    ui
    [iOS] Verify Home Page Displayed
    Wait For Element Visible    ${HOME_SEARCH_BAR}
    Wait For Element Visible    ${HOME_NOTIFICATION_ICON}
    Wait For Element Visible    ${HOME_PROFILE_ICON}

TC002 - Search Product
    [Documentation]    Verify product search functionality
    [Tags]    regression    search
    [iOS] Verify Home Page Displayed
    [iOS] Search Product    Test Product
    # Verify search results

TC003 - Open Side Menu
    [Documentation]    Verify side menu can be opened
    [Tags]    regression    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Open Menu
    # Verify menu is displayed

TC004 - Navigate To Notifications
    [Documentation]    Verify navigation to notifications screen
    [Tags]    regression    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Open Notifications
    # Verify notifications page

TC005 - Navigate To Profile
    [Documentation]    Verify navigation to profile screen
    [Tags]    regression    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Open Profile
    # Verify profile page

TC006 - Pull To Refresh Home Page
    [Documentation]    Verify pull to refresh functionality
    [Tags]    regression
    [iOS] Verify Home Page Displayed
    [iOS] Refresh Home Page
    [iOS] Verify Home Page Displayed

TC007 - Select Product From List
    [Documentation]    Verify user can select a product
    [Tags]    regression    product
    [iOS] Verify Home Page Displayed
    [iOS] Scroll To Products
    [iOS] Select First Product
    # Verify product detail page

# ==============================================================================
# NAVIGATION BAR TEST CASES
# ==============================================================================

TC008 - Navigate Using Tab Bar - Home
    [Documentation]    Verify home tab navigation
    [Tags]    regression    navigation
    [iOS] Navigate To Search
    [iOS] Navigate To Home
    [iOS] Verify Home Page Displayed

TC009 - Navigate Using Tab Bar - Cart
    [Documentation]    Verify cart tab navigation
    [Tags]    regression    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Navigate To Cart
    # Verify cart page

TC010 - Navigate Using Tab Bar - Profile
    [Documentation]    Verify profile tab navigation
    [Tags]    regression    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Navigate To Profile
    # Verify profile page

# ==============================================================================
# iOS SPECIFIC TEST CASES
# ==============================================================================

TC011 - Swipe Back Navigation
    [Documentation]    Verify iOS swipe back gesture
    [Tags]    ios-specific    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Open Profile
    [iOS] Swipe Back
    [iOS] Verify Home Page Displayed

TC012 - Handle Permission Popup
    [Documentation]    Verify permission popup handling
    [Tags]    ios-specific
    [iOS] Verify Home Page Displayed
    [iOS] Handle Permission Popup

TC013 - Navigate Using Tab Bar Index
    [Documentation]    Verify navigation using tab bar index
    [Tags]    ios-specific    navigation
    [iOS] Verify Home Page Displayed
    [iOS] Navigate Using Tab Bar    3
    # Verify third tab content
    [iOS] Navigate Using Tab Bar    1
    [iOS] Verify Home Page Displayed
