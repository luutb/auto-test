*** Settings ***
Documentation     Android Specific Keywords
Library           AppiumLibrary
Resource          base_keywords.robot

*** Keywords ***
# ==============================================================================
# ANDROID SPECIFIC ACTIONS
# ==============================================================================

Press Android Back Button
    [Documentation]    Press the Android hardware back button
    Press Keycode    4

Press Android Home Button
    [Documentation]    Press the Android home button
    Press Keycode    3

Press Android Menu Button
    [Documentation]    Press the Android menu button
    Press Keycode    82

Press Android Enter Key
    [Documentation]    Press the Enter key
    Press Keycode    66

Press Android Search Key
    [Documentation]    Press the Search key
    Press Keycode    84

Open Android Notifications
    [Documentation]    Open Android notification panel
    Open Notifications

Clear Android App Data
    [Documentation]    Clear app data and cache (requires restart)
    [Arguments]    ${app_package}
    Execute ADB Command    shell pm clear ${app_package}

Execute ADB Command
    [Documentation]    Execute ADB shell command
    [Arguments]    ${command}
    ${result}=    Execute Script    mobile: shell    {"command": "${command}"}
    RETURN    ${result}

Wait For Android Toast
    [Documentation]    Wait and verify Android toast message
    [Arguments]    ${toast_text}    ${timeout}=10s
    Wait Until Page Contains    ${toast_text}    ${timeout}

Scroll Down Android
    [Documentation]    Scroll down using UiScrollable (Android specific)
    [Arguments]    ${locator}=${EMPTY}
    IF    '${locator}' != '${EMPTY}'
        Execute Script    mobile: scroll    {"strategy": "accessibility id", "selector": "${locator}", "direction": "down"}
    ELSE
        Swipe By Percent    50    80    50    20    1000
    END

Scroll To Text Android
    [Documentation]    Scroll to text using UiScrollable
    [Arguments]    ${text}
    ${element}=    Set Variable    new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("${text}"))
    Click Element    android=new UiSelector().text("${text}")

Long Press Element Android
    [Documentation]    Long press on element
    [Arguments]    ${locator}    ${duration}=2000
    Long Press    ${locator}    ${duration}

Get Android Activity
    [Documentation]    Get current Android activity
    ${activity}=    Get Activity
    RETURN    ${activity}

Get Android Package
    [Documentation]    Get current Android package
    ${package}=    Get Appium Attribute    currentPackage
    RETURN    ${package}

Wait For Android Activity
    [Documentation]    Wait for specific activity to be visible
    [Arguments]    ${activity_name}    ${timeout}=30
    Wait Activity    ${activity_name}    ${timeout}

Switch To Android WebView
    [Documentation]    Switch to WebView context on Android
    ${contexts}=    Get Contexts
    FOR    ${context}    IN    @{contexts}
        IF    'WEBVIEW' in '${context}'
            Switch To Context    ${context}
            RETURN
        END
    END
    Fail    No WebView context found

Switch To Android Native
    [Documentation]    Switch back to native context
    Switch To Context    NATIVE_APP

Grant Android Permission
    [Documentation]    Grant runtime permission on Android
    [Arguments]    ${permission}
    Execute ADB Command    shell pm grant ${APP_PACKAGE} ${permission}

Deny Android Permission
    [Documentation]    Deny runtime permission on Android
    [Arguments]    ${permission}
    Execute ADB Command    shell pm revoke ${APP_PACKAGE} ${permission}

Set Android Network State
    [Documentation]    Enable or disable network
    [Arguments]    ${wifi}=true    ${data}=true
    Set Network Connection    ${wifi}    ${data}

Take Android Screenshot With ADB
    [Documentation]    Take screenshot using ADB
    [Arguments]    ${filename}=screenshot.png
    Execute ADB Command    shell screencap /sdcard/${filename}
    Execute ADB Command    pull /sdcard/${filename} reports/${filename}

# ==============================================================================
# ANDROID ELEMENT LOCATORS HELPERS
# ==============================================================================

Find Element By Android Resource Id
    [Documentation]    Find element by resource-id
    [Arguments]    ${resource_id}
    ${element}=    Set Variable    id=${resource_id}
    RETURN    ${element}

Find Element By Android Text
    [Documentation]    Find element by text
    [Arguments]    ${text}
    ${element}=    Set Variable    android=new UiSelector().text("${text}")
    RETURN    ${element}

Find Element By Android Content Desc
    [Documentation]    Find element by content-desc
    [Arguments]    ${content_desc}
    ${element}=    Set Variable    accessibility_id=${content_desc}
    RETURN    ${element}
