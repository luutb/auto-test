*** Settings ***
Library    AppiumLibrary    # Thư viện này chứa các từ khóa để điều khiển di động

*** Variables ***
# FIX 1: Loại bỏ /wd/hub cho Appium 2.x
${APPIUM_SERVER}    http://127.0.0.1:4723
${PLATFORM_NAME}    iOS
${PLATFORM_VERSION}    18.6  # <--- HÃY THAY THẾ PHIÊN BẢN SIMULATOR CỦA BẠN
${DEVICE_NAME}    iPhone 16 Pro  # <--- HÃY THAY THẾ TÊN SIMULATOR CỦA BẠN
${BUNDLE_ID}    com.sapo.dev  # ID của ứng dụng Safari

*** Test Cases ***
Mo Ung Dung Safari
    # 2. FIX 2: Thêm automationName bắt buộc cho iOS
    Open Application    ${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    deviceName=${DEVICE_NAME}
    ...    bundleId=${BUNDLE_ID}
    ...    automationName=XCUITest
    Sleep    5s
    Click Element    ${LOGIN_BUTTON_ID}
    Sleep    5s
    # 3. Đóng ứng dụng
    Close Application
