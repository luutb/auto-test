*** Settings ***
Documentation
...    ============================================================================
...    EXAMPLE 01: BASIC TEST - Hướng dẫn cơ bản viết Test Case
...    ============================================================================
...
...    File này hướng dẫn bạn cách viết test case đầu tiên.
...    Đọc kỹ comments để hiểu từng phần.
...
...    Author: QA Team
...    ============================================================================

# ============================================================================
# PHẦN 1: SETTINGS - Cấu hình test suite
# ============================================================================
# Resource: Import các file cần thiết
# Suite Setup: Chạy 1 lần khi BẮT ĐẦU suite
# Suite Teardown: Chạy 1 lần khi KẾT THÚC suite
# Test Setup: Chạy TRƯỚC MỖI test case
# Test Teardown: Chạy SAU MỖI test case

Suite Setup       Log    Suite Started - Chạy 1 lần đầu tiên
Suite Teardown    Log    Suite Ended - Chạy 1 lần cuối cùng
Test Setup        Log    Test Started - Chạy trước mỗi test
Test Teardown     Log    Test Ended - Chạy sau mỗi test

# Import thư viện
Library           AppiumLibrary
Library           Collections
Library           String

# Force Tags: LUÔN được gắn cho mọi test trong file
# Default Tags: Gắn cho test KHÔNG có tag riêng
Force Tags        example    tutorial
Default Tags      basic

# ============================================================================
# PHẦN 2: VARIABLES - Khai báo biến
# ============================================================================
# Quy tắc đặt tên:
#   - UPPER_CASE cho constants
#   - Prefix theo loại: URL_, EMAIL_, PASSWORD_, LOCATOR_...

*** Variables ***
# ----- Biến cấu hình -----
${APPIUM_SERVER}              http://127.0.0.1:4723
${PLATFORM}                   android

# ----- Biến test data -----
${VALID_EMAIL}                user@example.com
${VALID_PASSWORD}             Password123
${INVALID_EMAIL}              invalid-email
${INVALID_PASSWORD}           wrong

# ----- Biến timeout -----
${DEFAULT_TIMEOUT}            30s
${SHORT_TIMEOUT}              10s

# ----- Biến locator (ví dụ) -----
${LOCATOR_LOGIN_BUTTON}       id=com.app:id/btn_login
${LOCATOR_EMAIL_FIELD}        id=com.app:id/edt_email

# ============================================================================
# PHẦN 3: TEST CASES - Viết test cases
# ============================================================================

*** Test Cases ***
# ============================================================================
# VÍ DỤ 1: Test case đơn giản nhất
# ============================================================================
Example 01 - Test Case Co Ban Nhat
    [Documentation]
    ...    Đây là test case đơn giản nhất.
    ...    Chỉ log ra màn hình để minh họa cấu trúc.

    # Mỗi dòng là một step
    Log    Step 1: Đây là bước đầu tiên
    Log    Step 2: Đây là bước thứ hai
    Log    Step 3: Test case hoàn thành!

# ============================================================================
# VÍ DỤ 2: Test case với Tags
# ============================================================================
Example 02 - Test Case Voi Tags
    [Documentation]    Test case này có nhiều tags để phân loại.
    [Tags]    smoke    critical    login    positive

    # Tags giúp bạn filter khi chạy test
    # Ví dụ: robot --include smoke tests/
    Log    Test này được đánh dấu là smoke test
    Log    Test này là critical - không được fail
    Log    Test này thuộc feature login
    Log    Test này là positive test (happy path)

# ============================================================================
# VÍ DỤ 3: Test case với biến
# ============================================================================
Example 03 - Su Dung Bien
    [Documentation]    Cách sử dụng biến trong test case.
    [Tags]    basic

    # Sử dụng biến đã khai báo ở phần Variables
    Log    Email: ${VALID_EMAIL}
    Log    Password: ${VALID_PASSWORD}
    Log    Timeout: ${DEFAULT_TIMEOUT}

    # Tạo biến local trong test
    ${local_var}=    Set Variable    Đây là biến local
    Log    ${local_var}

    # Biến từ keyword
    ${random_string}=    Generate Random String    8
    Log    Random: ${random_string}

# ============================================================================
# VÍ DỤ 4: Test case với điều kiện
# ============================================================================
Example 04 - Dieu Kien If Else
    [Documentation]    Sử dụng điều kiện trong test.
    [Tags]    basic

    ${platform}=    Set Variable    android

    # Cách 1: Run Keyword If
    Run Keyword If    '${platform}' == 'android'
    ...    Log    Đang test trên Android
    ...    ELSE IF    '${platform}' == 'ios'
    ...    Log    Đang test trên iOS
    ...    ELSE
    ...    Log    Platform không xác định

    # Cách 2: IF block (Robot Framework 4+)
    IF    '${platform}' == 'android'
        Log    Android detected
    ELSE
        Log    Other platform
    END

# ============================================================================
# VÍ DỤ 5: Test case với vòng lặp
# ============================================================================
Example 05 - Vong Lap For Loop
    [Documentation]    Sử dụng vòng lặp trong test.
    [Tags]    basic

    # Lặp qua list
    @{fruits}=    Create List    Apple    Banana    Orange
    FOR    ${fruit}    IN    @{fruits}
        Log    Fruit: ${fruit}
    END

    # Lặp với range
    FOR    ${i}    IN RANGE    1    5
        Log    Số: ${i}
    END

    # Lặp với điều kiện thoát
    FOR    ${i}    IN RANGE    10
        Exit For Loop If    ${i} == 3
        Log    Index: ${i}
    END

# ============================================================================
# VÍ DỤ 6: Test case với assertion (kiểm tra)
# ============================================================================
Example 06 - Assertions Kiem Tra
    [Documentation]    Các cách kiểm tra kết quả trong test.
    [Tags]    basic    assertion

    ${actual}=    Set Variable    Hello World
    ${number}=    Set Variable    ${100}

    # So sánh bằng
    Should Be Equal    ${actual}    Hello World

    # So sánh số
    Should Be Equal As Numbers    ${number}    100

    # Kiểm tra chứa
    Should Contain    ${actual}    Hello
    Should Not Contain    ${actual}    Goodbye

    # Kiểm tra true/false
    ${is_valid}=    Set Variable    ${TRUE}
    Should Be True    ${is_valid}

    # Kiểm tra không rỗng
    Should Not Be Empty    ${actual}

    # Kiểm tra độ dài
    Length Should Be    ${actual}    11

# ============================================================================
# VÍ DỤ 7: Test case gọi Keyword
# ============================================================================
Example 07 - Goi Custom Keyword
    [Documentation]    Cách gọi keyword tự định nghĩa.
    [Tags]    basic

    # Gọi keyword không có tham số
    My Simple Keyword

    # Gọi keyword có tham số
    My Keyword With Arguments    Hello    World

    # Gọi keyword và lấy kết quả
    ${result}=    My Keyword Returns Value    5    3
    Log    Kết quả: ${result}
    Should Be Equal As Numbers    ${result}    8

# ============================================================================
# VÍ DỤ 8: Test case với Setup/Teardown riêng
# ============================================================================
Example 08 - Setup Teardown Rieng
    [Documentation]    Test case có setup/teardown riêng.
    [Tags]    advanced
    [Setup]    Log    SETUP RIÊNG cho test này
    [Teardown]    Log    TEARDOWN RIÊNG cho test này

    Log    Đây là body của test
    Log    Setup riêng chạy trước body
    Log    Teardown riêng chạy sau body

# ============================================================================
# VÍ DỤ 9: Test case với Timeout
# ============================================================================
Example 09 - Test Voi Timeout
    [Documentation]    Test case có giới hạn thời gian.
    [Tags]    basic
    [Timeout]    30s

    # Test sẽ fail nếu chạy quá 30 giây
    Log    Test này có timeout 30 giây
    Sleep    1s
    Log    Hoàn thành trong timeout

# ============================================================================
# VÍ DỤ 10: Test case SKIP
# ============================================================================
Example 10 - Test Bi Skip
    [Documentation]    Test case này bị skip (không chạy).
    [Tags]    skip    not-ready

    Skip    Test này chưa sẵn sàng - đang phát triển

    # Code bên dưới không được thực thi
    Log    Dòng này không bao giờ chạy

# ============================================================================
# PHẦN 4: KEYWORDS - Định nghĩa keywords
# ============================================================================

*** Keywords ***
# ============================================================================
# Keyword đơn giản
# ============================================================================
My Simple Keyword
    [Documentation]    Keyword không có tham số
    Log    Đây là keyword đơn giản
    Log    Có thể có nhiều steps

# ============================================================================
# Keyword có tham số
# ============================================================================
My Keyword With Arguments
    [Documentation]    Keyword có tham số
    [Arguments]    ${arg1}    ${arg2}
    Log    Argument 1: ${arg1}
    Log    Argument 2: ${arg2}

# ============================================================================
# Keyword trả về giá trị
# ============================================================================
My Keyword Returns Value
    [Documentation]    Keyword trả về kết quả
    [Arguments]    ${a}    ${b}
    ${sum}=    Evaluate    ${a} + ${b}
    RETURN    ${sum}

# ============================================================================
# Keyword có giá trị mặc định
# ============================================================================
My Keyword With Default
    [Documentation]    Keyword có tham số mặc định
    [Arguments]    ${name}    ${greeting}=Hello
    Log    ${greeting}, ${name}!

# ============================================================================
# Keyword xử lý lỗi
# ============================================================================
My Safe Keyword
    [Documentation]    Keyword xử lý lỗi an toàn
    [Arguments]    ${locator}
    ${status}=    Run Keyword And Return Status
    ...    Log    Trying: ${locator}
    Run Keyword If    not ${status}
    ...    Log    Keyword failed but we continue    WARN
