*** Settings ***
Documentation     Base Keywords - Common actions for mobile automation
Library           AppiumLibrary
Library           Collections
Library           String
Library           OperatingSystem
Library           DateTime

*** Keywords ***
# ==============================================================================
# SESSION MANAGEMENT
# ==============================================================================

Open Android Application
    [Documentation]    Open Android application with specified capabilities
    [Arguments]    ${server}    ${device_name}    ${platform_version}    ${app_package}    ${app_activity}
    Open Application    ${server}
    ...    platformName=Android
    ...    automationName=UiAutomator2
    ...    deviceName=${device_name}
    ...    platformVersion=${platform_version}
    ...    appPackage=${app_package}
    ...    appActivity=${app_activity}
    ...    noReset=true
    ...    autoGrantPermissions=true
    ...    newCommandTimeout=300

Open iOS Application
    [Documentation]    Open iOS application with specified capabilities
    [Arguments]    ${server}    ${device_name}    ${platform_version}    ${bundle_id}
    Open Application    ${server}
    ...    platformName=iOS
    ...    automationName=XCUITest
    ...    deviceName=${device_name}
    ...    platformVersion=${platform_version}
    ...    bundleId=${bundle_id}
    ...    noReset=true
    ...    newCommandTimeout=300

Close App Session
    [Documentation]    Close current application session
    Close Application

Restart Application
    [Documentation]    Restart the application
    Reset Application

# ==============================================================================
# WAIT KEYWORDS
# ==============================================================================

Wait For Element Visible
    [Documentation]    Wait for element to be visible
    [Arguments]    ${locator}    ${timeout}=30s
    Wait Until Element Is Visible    ${locator}    ${timeout}

Wait For Element Clickable
    [Documentation]    Wait for element to be clickable
    [Arguments]    ${locator}    ${timeout}=30s
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Wait Until Element Is Enabled    ${locator}    ${timeout}

Wait For Element Not Visible
    [Documentation]    Wait for element to disappear
    [Arguments]    ${locator}    ${timeout}=30s
    Wait Until Page Does Not Contain Element    ${locator}    ${timeout}

Wait Until Element Is Enabled
    [Documentation]    Wait until element is enabled (custom implementation for AppiumLibrary)
    [Arguments]    ${locator}    ${timeout}=30s
    Wait Until Keyword Succeeds    ${timeout}    1s    Element Should Be Enabled    ${locator}

Wait And Click Element
    [Documentation]    Wait for element to be visible and click
    [Arguments]    ${locator}    ${timeout}=30s
    Wait For Element Clickable    ${locator}    ${timeout}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Wait for element and input text
    [Arguments]    ${locator}    ${text}    ${timeout}=30s
    Wait For Element Visible    ${locator}    ${timeout}
    Clear Text    ${locator}
    Input Text    ${locator}    ${text}

# ==============================================================================
# ELEMENT INTERACTION
# ==============================================================================

Safe Click Element
    [Documentation]    Safely click element with retry
    [Arguments]    ${locator}    ${retry}=3
    FOR    ${i}    IN RANGE    ${retry}
        ${status}=    Run Keyword And Return Status    Click Element    ${locator}
        IF    ${status}    RETURN
        Sleep    1s
    END
    Fail    Failed to click element: ${locator}

Safe Input Text
    [Documentation]    Safely input text with clear
    [Arguments]    ${locator}    ${text}
    Wait For Element Visible    ${locator}
    Clear Text    ${locator}
    Input Text    ${locator}    ${text}

Get Element Text Safely
    [Documentation]    Get element text with error handling
    [Arguments]    ${locator}    ${default}=${EMPTY}
    ${status}    ${value}=    Run Keyword And Ignore Error    Get Text    ${locator}
    ${result}=    Set Variable If    '${status}' == 'PASS'    ${value}    ${default}
    RETURN    ${result}

Get Value
    [Documentation]    Get element value attribute (for input fields)
    [Arguments]    ${locator}
    ${value}=    Get Element Attribute    ${locator}    value
    RETURN    ${value}

Element Should Be Present
    [Documentation]    Verify element is present on screen
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Page Contains Element    ${locator}    ${timeout}

Element Should Not Be Present
    [Documentation]    Verify element is not present on screen
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Page Does Not Contain Element    ${locator}    ${timeout}

# ==============================================================================
# SCROLL & SWIPE
# ==============================================================================

Scroll Down
    [Documentation]    Scroll down on the screen
    Swipe By Percent    50    80    50    20    1000

Scroll Up
    [Documentation]    Scroll up on the screen
    Swipe By Percent    50    20    50    80    1000

Scroll To Element
    [Documentation]    Scroll until element is visible
    [Arguments]    ${locator}    ${max_scrolls}=5
    FOR    ${i}    IN RANGE    ${max_scrolls}
        ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${locator}
        IF    ${status}    RETURN
        Scroll Down
    END
    Fail    Element not found after scrolling: ${locator}

Swipe Left
    [Documentation]    Swipe left on the screen
    Swipe By Percent    80    50    20    50    500

Swipe Right
    [Documentation]    Swipe right on the screen
    Swipe By Percent    20    50    80    50    500

Swipe Down
    [Documentation]    Swipe down on the screen (pull to refresh gesture)
    Swipe By Percent    50    30    50    80    800

Swipe Up
    [Documentation]    Swipe up on the screen
    Swipe By Percent    50    80    50    30    800

Swipe Left On Element
    [Documentation]    Swipe left on a specific element
    [Arguments]    ${locator}    ${offset}=50
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    ${start_x}=    Evaluate    int(${location['x']} + ${size['width']} - ${offset})
    ${end_x}=    Evaluate    int(${location['x']} + ${offset})
    ${y}=    Evaluate    int(${location['y']} + ${size['height']} / 2)
    Swipe    start_x=${start_x}    start_y=${y}    offset_x=${end_x}    offset_y=${y}    duration=500

Swipe Right On Element
    [Documentation]    Swipe right on a specific element
    [Arguments]    ${locator}    ${offset}=50
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    ${start_x}=    Evaluate    int(${location['x']} + ${offset})
    ${end_x}=    Evaluate    int(${location['x']} + ${size['width']} - ${offset})
    ${y}=    Evaluate    int(${location['y']} + ${size['height']} / 2)
    Swipe    start_x=${start_x}    start_y=${y}    offset_x=${end_x}    offset_y=${y}    duration=500

# ==============================================================================
# VERIFICATION KEYWORDS
# ==============================================================================

Verify Text Present
    [Documentation]    Verify text is present on screen
    [Arguments]    ${text}
    Wait Until Page Contains    ${text}    30s

Verify Text Not Present
    [Documentation]    Verify text is not present on screen
    [Arguments]    ${text}
    Wait Until Page Does Not Contain    ${text}    30s

Verify Element Text
    [Documentation]    Verify element contains expected text
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Contain    ${actual_text}    ${expected_text}

Verify Element Attribute
    [Documentation]    Verify element attribute value
    [Arguments]    ${locator}    ${attribute}    ${expected_value}
    ${actual_value}=    Get Element Attribute    ${locator}    ${attribute}
    Should Be Equal    ${actual_value}    ${expected_value}

# ==============================================================================
# SCREENSHOT & LOGGING
# ==============================================================================

Capture Screen On Failure
    [Documentation]    Capture screenshot on test failure
    ${time}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    Capture Page Screenshot    FAILURE_${time}.png

Log Element Info
    [Documentation]    Log element information for debugging
    [Arguments]    ${locator}
    ${text}=    Get Text    ${locator}
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    Log    Element: ${locator} - Text: ${text} - Location: ${location} - Size: ${size}

# ==============================================================================
# UTILITY KEYWORDS
# ==============================================================================

Generate Random Alphanumeric
    [Documentation]    Generate random alphanumeric string
    [Arguments]    ${length}=8
    ${random}=    String.Generate Random String    ${length}    [LETTERS][NUMBERS]
    RETURN    ${random}

Generate Random Email
    [Documentation]    Generate random email address
    ${random}=    String.Generate Random String    8    [LOWER]
    ${email}=    Set Variable    test_${random}@example.com
    RETURN    ${email}

Generate Random Phone
    [Documentation]    Generate random Vietnamese phone number
    ${random}=    String.Generate Random String    8    [NUMBERS]
    ${phone}=    Set Variable    09${random}
    RETURN    ${phone}

Wait For Loading Complete
    [Documentation]    Wait for loading indicator to disappear
    [Arguments]    ${loading_locator}    ${timeout}=30s
    ${status}=    Run Keyword And Return Status
    ...    Wait Until Page Does Not Contain Element    ${loading_locator}    ${timeout}
    IF    not ${status}    Log    Loading indicator still present    WARN

Hide Keyboard If Visible
    [Documentation]    Hide keyboard if it's currently visible
    ${status}=    Run Keyword And Return Status    Hide Keyboard
    IF    not ${status}    Log    Keyboard not visible or could not be hidden    DEBUG
