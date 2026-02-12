*** Settings ***
Documentation     Home Page - Common home page actions (platform independent)
Resource          base_page.robot

*** Keywords ***
# ==============================================================================
# HOME PAGE ACTIONS
# ==============================================================================

Verify Home Page Displayed
    [Documentation]    Verify home page is loaded
    [Arguments]    ${home_identifier}
    Verify Page Loaded    ${home_identifier}

Open Menu
    [Documentation]    Open side menu or hamburger menu
    [Arguments]    ${menu_button_locator}
    Wait And Click Element    ${menu_button_locator}

Search Product
    [Documentation]    Search for product using search bar
    [Arguments]    ${search_locator}    ${search_text}
    Wait And Click Element    ${search_locator}
    Wait And Input Text    ${search_locator}    ${search_text}
    Hide Keyboard If Visible

Open Notifications
    [Documentation]    Open notifications screen
    [Arguments]    ${notification_locator}
    Wait And Click Element    ${notification_locator}

Open Profile
    [Documentation]    Open user profile
    [Arguments]    ${profile_locator}
    Wait And Click Element    ${profile_locator}

Select Category
    [Documentation]    Select a product category
    [Arguments]    ${category_locator}
    Wait And Click Element    ${category_locator}

Select Product
    [Documentation]    Select a product from list
    [Arguments]    ${product_locator}
    Wait And Click Element    ${product_locator}

Refresh Home Page
    [Documentation]    Pull to refresh home page
    Perform Pull To Refresh

Scroll To Product List
    [Documentation]    Scroll to product list section
    [Arguments]    ${product_list_locator}
    Scroll Page To Element    ${product_list_locator}

Get Banner Text
    [Documentation]    Get promotional banner text
    [Arguments]    ${banner_locator}
    ${text}=    Get Text    ${banner_locator}
    RETURN    ${text}

# ==============================================================================
# NAVIGATION BAR ACTIONS
# ==============================================================================

Navigate To Home Tab
    [Documentation]    Navigate to home tab
    [Arguments]    ${home_tab_locator}
    Wait And Click Element    ${home_tab_locator}

Navigate To Search Tab
    [Documentation]    Navigate to search tab
    [Arguments]    ${search_tab_locator}
    Wait And Click Element    ${search_tab_locator}

Navigate To Cart Tab
    [Documentation]    Navigate to cart tab
    [Arguments]    ${cart_tab_locator}
    Wait And Click Element    ${cart_tab_locator}

Navigate To Notification Tab
    [Documentation]    Navigate to notification tab
    [Arguments]    ${notification_tab_locator}
    Wait And Click Element    ${notification_tab_locator}

Navigate To Profile Tab
    [Documentation]    Navigate to profile tab
    [Arguments]    ${profile_tab_locator}
    Wait And Click Element    ${profile_tab_locator}
