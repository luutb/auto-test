*** Settings ***
Documentation     Base Page - Abstract base for all page objects
Library           AppiumLibrary
Resource          ../../resources/keywords/base_keywords.robot

*** Keywords ***
# ==============================================================================
# BASE PAGE KEYWORDS
# ==============================================================================
# These keywords should be inherited by all page objects

Verify Page Loaded
    [Documentation]    Verify page is loaded (override in child pages)
    [Arguments]    ${page_identifier}
    Wait For Element Visible    ${page_identifier}    30s

Navigate Back
    [Documentation]    Navigate to previous page
    Go Back

Wait For Page Loading
    [Documentation]    Wait for page loading indicator to disappear
    [Arguments]    ${loading_indicator}=${EMPTY}    ${timeout}=30s
    Run Keyword If    '${loading_indicator}' != '${EMPTY}'
    ...    Wait For Element Not Visible    ${loading_indicator}    ${timeout}

Take Page Screenshot
    [Documentation]    Take screenshot of current page
    [Arguments]    ${name}=page_screenshot
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    Capture Page Screenshot    ${name}_${timestamp}.png

Get Page Title
    [Documentation]    Get page title if available
    [Arguments]    ${title_locator}
    ${title}=    Get Text    ${title_locator}
    RETURN    ${title}

Verify Element Exists On Page
    [Documentation]    Verify element exists on current page
    [Arguments]    ${locator}
    Element Should Be Present    ${locator}

Verify Element Not Exists On Page
    [Documentation]    Verify element does not exist on current page
    [Arguments]    ${locator}
    Element Should Not Be Present    ${locator}

Scroll Page To Element
    [Documentation]    Scroll page until element is visible
    [Arguments]    ${locator}
    Scroll To Element    ${locator}

Perform Pull To Refresh
    [Documentation]    Pull to refresh current page
    Swipe By Percent    50    20    50    80    500

Get All Elements On Page
    [Documentation]    Get all matching elements on page
    [Arguments]    ${locator}
    @{elements}=    Get Webelements    ${locator}
    RETURN    @{elements}

Count Elements On Page
    [Documentation]    Count number of elements matching locator
    [Arguments]    ${locator}
    ${count}=    Get Matching Xpath Count    ${locator}
    RETURN    ${count}
