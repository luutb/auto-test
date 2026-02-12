*** Settings ***
Documentation     iOS Specific Keywords
Library           AppiumLibrary
Resource          base_keywords.robot

*** Keywords ***
# ==============================================================================
# iOS SPECIFIC ACTIONS
# ==============================================================================

Tap iOS Alert Button
    [Documentation]    Tap button on iOS alert dialog
    [Arguments]    ${button_text}
    Wait For Element Visible    accessibility_id=${button_text}
    Click Element    accessibility_id=${button_text}

Handle Alert
    [Documentation]    Handle iOS alert - custom implementation for AppiumLibrary
    [Arguments]    ${action}=ACCEPT
    ${accept_buttons}=    Create List    Allow    OK    Accept    Yes    Cho phép    Đồng ý
    ${dismiss_buttons}=    Create List    Don't Allow    Cancel    Dismiss    No    Không cho phép    Hủy
    ${buttons}=    Set Variable If    '${action}' == 'ACCEPT'    ${accept_buttons}    ${dismiss_buttons}
    FOR    ${button}    IN    @{buttons}
        ${status}=    Run Keyword And Return Status    Click Element    accessibility_id=${button}
        IF    ${status}    RETURN
    END

Accept iOS Alert
    [Documentation]    Accept/dismiss iOS system alert
    Handle Alert    action=ACCEPT

Dismiss iOS Alert
    [Documentation]    Dismiss iOS system alert
    Handle Alert    action=DISMISS

Handle iOS Permission Alert
    [Documentation]    Handle iOS permission popup
    [Arguments]    ${action}=Allow
    ${status}=    Run Keyword And Return Status
    ...    Wait For Element Visible    accessibility_id=${action}    5s
    IF    ${status}    Click Element    accessibility_id=${action}

Allow iOS Notification Permission
    [Documentation]    Allow notification permission on iOS
    Handle iOS Permission Alert    Allow

Deny iOS Permission
    [Documentation]    Deny permission on iOS
    Handle iOS Permission Alert    Don't Allow

Swipe iOS Picker
    [Documentation]    Swipe picker wheel on iOS
    [Arguments]    ${locator}    ${direction}=down
    ${x}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    IF    '${direction}' == 'down'
        Swipe By Percent    50    60    50    40    500
    ELSE
        Swipe By Percent    50    40    50    60    500
    END

Tap iOS Coordinates
    [Documentation]    Tap at specific coordinates on iOS
    [Arguments]    ${x}    ${y}
    Click A Point    ${x}    ${y}

Long Press iOS Element
    [Documentation]    Long press on element (iOS)
    [Arguments]    ${locator}    ${duration}=2
    Long Press    ${locator}    ${duration}

Scroll iOS Table View
    [Documentation]    Scroll iOS table view
    [Arguments]    ${direction}=down
    IF    '${direction}' == 'down'
        Swipe By Percent    50    80    50    30    800
    ELSE
        Swipe By Percent    50    30    50    80    800
    END

Pull To Refresh iOS
    [Documentation]    Pull to refresh on iOS
    Swipe By Percent    50    30    50    80    500

Activate iOS App
    [Documentation]    Activate/bring app to foreground
    [Arguments]    ${bundle_id}
    Activate Application    ${bundle_id}

Terminate iOS App
    [Documentation]    Terminate iOS app
    [Arguments]    ${bundle_id}
    Terminate Application    ${bundle_id}

Get iOS App State
    [Documentation]    Get iOS application state
    [Arguments]    ${bundle_id}
    ${state}=    Query App State    ${bundle_id}
    RETURN    ${state}

Switch To iOS WebView
    [Documentation]    Switch to WebView context on iOS
    ${contexts}=    Get Contexts
    FOR    ${context}    IN    @{contexts}
        ${is_webview}=    Evaluate    'WEBVIEW' in '''${context}'''
        IF    ${is_webview}
            Switch To Context    ${context}
            RETURN
        END
    END
    Fail    No WebView context found

Switch To iOS Native
    [Documentation]    Switch back to native context
    Switch To Context    NATIVE_APP

Set iOS Pasteboard
    [Documentation]    Set text to iOS pasteboard (clipboard)
    [Arguments]    ${text}
    Execute Script    mobile: setPasteboard    {"content": "${text}", "contentType": "plaintext"}

Get iOS Pasteboard
    [Documentation]    Get text from iOS pasteboard
    ${content}=    Execute Script    mobile: getPasteboard    {"contentType": "plaintext"}
    RETURN    ${content}

Take iOS Screenshot
    [Documentation]    Take screenshot on iOS
    [Arguments]    ${filename}=ios_screenshot.png
    Capture Page Screenshot    ${filename}

Lock iOS Device
    [Documentation]    Lock iOS device
    [Arguments]    ${seconds}=2
    Lock    ${seconds}

Unlock iOS Device
    [Documentation]    Unlock iOS device
    Unlock

Shake iOS Device
    [Documentation]    Simulate shake gesture on iOS
    Shake

# ==============================================================================
# iOS ELEMENT LOCATOR HELPERS
# ==============================================================================

Find Element By iOS Accessibility Id
    [Documentation]    Find element by accessibility id
    [Arguments]    ${accessibility_id}
    ${element}=    Set Variable    accessibility_id=${accessibility_id}
    RETURN    ${element}

Find Element By iOS Predicate
    [Documentation]    Find element by iOS predicate string
    [Arguments]    ${predicate}
    ${element}=    Set Variable    -ios predicate string:${predicate}
    RETURN    ${element}

Find Element By iOS Class Chain
    [Documentation]    Find element by iOS class chain
    [Arguments]    ${class_chain}
    ${element}=    Set Variable    -ios class chain:${class_chain}
    RETURN    ${element}

Find iOS Element By Label
    [Documentation]    Find iOS element by label
    [Arguments]    ${label}
    ${element}=    Set Variable    -ios predicate string:label == "${label}"
    RETURN    ${element}

Find iOS Element By Name
    [Documentation]    Find iOS element by name
    [Arguments]    ${name}
    ${element}=    Set Variable    -ios predicate string:name == "${name}"
    RETURN    ${element}

Find iOS Element Contains Text
    [Documentation]    Find iOS element that contains text
    [Arguments]    ${text}
    ${element}=    Set Variable    -ios predicate string:label CONTAINS "${text}"
    RETURN    ${element}

# ==============================================================================
# iOS KEYBOARD HANDLING
# ==============================================================================

Hide iOS Keyboard
    [Documentation]    Hide keyboard on iOS
    Hide Keyboard    key_name=Done

Tap iOS Keyboard Done
    [Documentation]    Tap Done button on iOS keyboard
    ${status}=    Run Keyword And Return Status    Click Element    accessibility_id=Done
    IF    not ${status}    Hide Keyboard

Tap iOS Keyboard Return
    [Documentation]    Tap Return button on iOS keyboard
    ${status}=    Run Keyword And Return Status    Click Element    accessibility_id=Return
    IF    not ${status}    Click Element    accessibility_id=return

Clear iOS Text Field
    [Documentation]    Clear text field on iOS
    [Arguments]    ${locator}
    Wait For Element Visible    ${locator}
    Clear Text    ${locator}

Type iOS Text
    [Documentation]    Type text on iOS with keyboard handling
    [Arguments]    ${locator}    ${text}    ${hide_keyboard}=true
    Wait For Element Visible    ${locator}
    Clear Text    ${locator}
    Input Text    ${locator}    ${text}
    IF    ${hide_keyboard}    Hide iOS Keyboard
