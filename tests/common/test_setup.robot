*** Settings ***
Documentation     Common Test Setup and Teardown
Library           AppiumLibrary
Library           Collections
Library           String
Library           OperatingSystem
Resource          ../../resources/keywords/base_keywords.robot

*** Variables ***
# Appium Server
${APPIUM_SERVER}           http://127.0.0.1:4723

# Platform Selection (override via command line: -v PLATFORM:android)
${PLATFORM}                ios

# Android Default Config
${ANDROID_DEVICE_NAME}     Android Emulator
${ANDROID_VERSION}         14
${ANDROID_APP_PACKAGE}     com.sapo.dev
${ANDROID_APP_ACTIVITY}    .MainActivity

# iOS Default Config
${IOS_DEVICE_NAME}         iPhone 16 Pro
${IOS_VERSION}             18.6
${IOS_BUNDLE_ID}           com.sapo.dev

# Test Data
${TEST_EMAIL}              test@example.com
${TEST_PASSWORD}           Test@123

*** Keywords ***
# ==============================================================================
# SUITE SETUP/TEARDOWN
# ==============================================================================

Setup Test Suite
    [Documentation]    Common test suite setup
    Log    Starting Test Suite on ${PLATFORM}    console=yes
    Set Appium Timeout    30

Teardown Test Suite
    [Documentation]    Common test suite teardown
    Close All Applications
    Log    Test Suite Completed    console=yes

# ==============================================================================
# TEST SETUP/TEARDOWN
# ==============================================================================

Setup Test
    [Documentation]    Common test case setup - Opens application
    IF    '${PLATFORM}' == 'android'
        Open Android App
    ELSE IF    '${PLATFORM}' == 'ios'
        Open iOS App
    ELSE
        Fail    Invalid platform: ${PLATFORM}. Use 'android' or 'ios'
    END

Teardown Test
    [Documentation]    Common test case teardown
    Run Keyword If Test Failed    Capture Screen On Failure
    Close Application

# ==============================================================================
# APPLICATION LAUNCH
# ==============================================================================

Open Android App
    [Documentation]    Open Android application
    Open Android Application
    ...    ${APPIUM_SERVER}
    ...    ${ANDROID_DEVICE_NAME}
    ...    ${ANDROID_VERSION}
    ...    ${ANDROID_APP_PACKAGE}
    ...    ${ANDROID_APP_ACTIVITY}
    Sleep    3s    Wait for app to fully load

Open iOS App
    [Documentation]    Open iOS application
    Open iOS Application
    ...    ${APPIUM_SERVER}
    ...    ${IOS_DEVICE_NAME}
    ...    ${IOS_VERSION}
    ...    ${IOS_BUNDLE_ID}
    Sleep    3s    Wait for app to fully load

# ==============================================================================
# UTILITY KEYWORDS
# ==============================================================================

Restart App
    [Documentation]    Restart the application
    Reset Application
    Sleep    3s

Launch App Without Reset
    [Documentation]    Launch app without clearing data
    Launch Application

Is Android
    [Documentation]    Check if current platform is Android
    ${is_android}=    Evaluate    '${PLATFORM}'.lower() == 'android'
    RETURN    ${is_android}

Is iOS
    [Documentation]    Check if current platform is iOS
    ${is_ios}=    Evaluate    '${PLATFORM}'.lower() == 'ios'
    RETURN    ${is_ios}

Run Platform Keyword
    [Documentation]    Run keyword based on platform
    [Arguments]    ${android_keyword}    ${ios_keyword}    @{args}
    ${is_android}=    Is Android
    IF    ${is_android}
        Run Keyword    ${android_keyword}    @{args}
    ELSE
        Run Keyword    ${ios_keyword}    @{args}
    END
