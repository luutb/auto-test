*** Settings ***
Documentation     Android Home Page - Android specific home page implementation
Resource          ../common/home_page.robot
Resource          ../../resources/keywords/android_keywords.robot
Resource          ../../resources/locators/android_locators.robot

*** Keywords ***
# ==============================================================================
# ANDROID HOME PAGE
# ==============================================================================

[Android] Verify Home Page Displayed
    [Documentation]    Verify Android home page is displayed
    Verify Home Page Displayed    ${HOME_MENU_BUTTON}

[Android] Open Menu
    [Documentation]    Open side menu on Android
    Open Menu    ${HOME_MENU_BUTTON}

[Android] Search Product
    [Documentation]    Search product on Android
    [Arguments]    ${search_text}
    Search Product    ${HOME_SEARCH_BAR}    ${search_text}
    Press Android Enter Key

[Android] Open Notifications
    [Documentation]    Open notifications on Android
    Open Notifications    ${HOME_NOTIFICATION_ICON}

[Android] Open Profile
    [Documentation]    Open profile on Android
    Open Profile    ${HOME_PROFILE_ICON}

[Android] Refresh Home Page
    [Documentation]    Refresh home page on Android
    Refresh Home Page

[Android] Select First Product
    [Documentation]    Select first product in list
    Wait For Element Visible    ${HOME_PRODUCT_LIST}
    ${first_product}=    Set Variable    xpath=//android.widget.RecyclerView[@resource-id='com.sapo.dev:id/rv_products']/android.view.ViewGroup[1]
    Wait And Click Element    ${first_product}

[Android] Scroll To Products
    [Documentation]    Scroll to product list on Android
    Scroll To Product List    ${HOME_PRODUCT_LIST}

# ==============================================================================
# ANDROID NAVIGATION
# ==============================================================================

[Android] Navigate To Home
    [Documentation]    Navigate to home tab on Android
    Navigate To Home Tab    ${NAV_HOME_TAB}

[Android] Navigate To Search
    [Documentation]    Navigate to search tab on Android
    Navigate To Search Tab    ${NAV_SEARCH_TAB}

[Android] Navigate To Cart
    [Documentation]    Navigate to cart tab on Android
    Navigate To Cart Tab    ${NAV_CART_TAB}

[Android] Navigate To Notifications
    [Documentation]    Navigate to notification tab on Android
    Navigate To Notification Tab    ${NAV_NOTIFICATION_TAB}

[Android] Navigate To Profile
    [Documentation]    Navigate to profile tab on Android
    Navigate To Profile Tab    ${NAV_PROFILE_TAB}

[Android] Go Back From Home
    [Documentation]    Press back button from home page
    Press Android Back Button
