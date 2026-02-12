*** Settings ***
Documentation     iOS Home Page - iOS specific home page implementation
Resource          ../common/home_page.robot
Resource          ../../resources/keywords/ios_keywords.robot
Resource          ../../resources/locators/ios_locators.robot

*** Keywords ***
# ==============================================================================
# iOS HOME PAGE
# ==============================================================================

[iOS] Verify Home Page Displayed
    [Documentation]    Verify iOS home page is displayed
    Verify Home Page Displayed    ${HOME_MENU_BUTTON}

[iOS] Open Menu
    [Documentation]    Open side menu on iOS
    Open Menu    ${HOME_MENU_BUTTON}

[iOS] Search Product
    [Documentation]    Search product on iOS
    [Arguments]    ${search_text}
    Search Product    ${HOME_SEARCH_BAR}    ${search_text}
    Tap iOS Keyboard Done

[iOS] Open Notifications
    [Documentation]    Open notifications on iOS
    Open Notifications    ${HOME_NOTIFICATION_ICON}

[iOS] Open Profile
    [Documentation]    Open profile on iOS
    Open Profile    ${HOME_PROFILE_ICON}

[iOS] Refresh Home Page
    [Documentation]    Pull to refresh home page on iOS
    Pull To Refresh iOS

[iOS] Select First Product
    [Documentation]    Select first product in list
    Wait For Element Visible    ${HOME_PRODUCT_LIST}
    ${first_product}=    Set Variable    ${HOME_FIRST_PRODUCT}
    Wait And Click Element    ${first_product}

[iOS] Scroll To Products
    [Documentation]    Scroll to product list on iOS
    Scroll To Product List    ${HOME_PRODUCT_LIST}

# ==============================================================================
# iOS NAVIGATION
# ==============================================================================

[iOS] Navigate To Home
    [Documentation]    Navigate to home tab on iOS
    Navigate To Home Tab    ${NAV_HOME_TAB}

[iOS] Navigate To Search
    [Documentation]    Navigate to search tab on iOS
    Navigate To Search Tab    ${NAV_SEARCH_TAB}

[iOS] Navigate To Cart
    [Documentation]    Navigate to cart tab on iOS
    Navigate To Cart Tab    ${NAV_CART_TAB}

[iOS] Navigate To Notifications
    [Documentation]    Navigate to notification tab on iOS
    Navigate To Notification Tab    ${NAV_NOTIFICATION_TAB}

[iOS] Navigate To Profile
    [Documentation]    Navigate to profile tab on iOS
    Navigate To Profile Tab    ${NAV_PROFILE_TAB}

[iOS] Navigate Using Tab Bar
    [Documentation]    Navigate using iOS tab bar
    [Arguments]    ${tab_index}
    ${tab_locator}=    Set Variable    -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[${tab_index}]
    Wait And Click Element    ${tab_locator}

[iOS] Swipe Back
    [Documentation]    Swipe back gesture on iOS
    Swipe Right

[iOS] Handle Permission Popup
    [Documentation]    Handle any permission popup on home page
    Handle iOS Permission Alert    Allow
