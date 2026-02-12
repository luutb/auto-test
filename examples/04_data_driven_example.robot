*** Settings ***
Documentation
...    ============================================================================
...    EXAMPLE 04: DATA-DRIVEN TEST - Test với nhiều bộ dữ liệu
...    ============================================================================
...
...    File này hướng dẫn cách viết data-driven tests.
...    Thay vì copy-paste test case, dùng 1 template chạy với nhiều data.
...
...    Lợi ích:
...    - Giảm duplicate code
...    - Dễ thêm test data mới
...    - Dễ maintain
...
...    Author: QA Team
...    ============================================================================

Library           AppiumLibrary
Library           DataDriver    file=../data/testdata/login_data.csv    dialect=excel

Force Tags        data-driven    example
Default Tags      regression

*** Variables ***
${APPIUM_SERVER}          http://127.0.0.1:4723
${LOGIN_EMAIL_INPUT}      id=com.app:id/edt_email
${LOGIN_PASSWORD_INPUT}   id=com.app:id/edt_password
${LOGIN_BUTTON}           id=com.app:id/btn_login
${LOGIN_ERROR}            id=com.app:id/tv_error
${HOME_SCREEN}            id=com.app:id/home_container

*** Test Cases ***
# ============================================================================
# CÁCH 1: Data-Driven với Test Template
# ============================================================================
# Dùng khi có nhiều data cần test cùng 1 flow

Login With Multiple Credentials
    [Documentation]    Test login với nhiều bộ credentials
    [Template]    Verify Login With Credentials

    # Email               Password          Expected Result
    valid@test.com        Password123       success
    invalid@test.com      Password123       error
    valid@test.com        wrongpass         error
    ${EMPTY}              Password123       error
    valid@test.com        ${EMPTY}          error
    admin@test.com        Admin@123         success
    user@test.com         User@456          success

# ============================================================================
# CÁCH 2: Data-Driven với FOR Loop
# ============================================================================

Login With Data From List
    [Documentation]    Test login sử dụng data từ list
    [Tags]    data-driven

    @{test_data}=    Create List
    ...    valid@test.com|Password123|success
    ...    invalid@test.com|Password123|error
    ...    ${EMPTY}|Password123|error

    FOR    ${data}    IN    @{test_data}
        @{parts}=    Split String    ${data}    |
        ${email}=    Set Variable    ${parts}[0]
        ${password}=    Set Variable    ${parts}[1]
        ${expected}=    Set Variable    ${parts}[2]

        Log    Testing: ${email} / ${password} => Expected: ${expected}
        # Gọi keyword test
        # Verify Login With Credentials    ${email}    ${password}    ${expected}
    END

# ============================================================================
# CÁCH 3: Data-Driven với Dictionary
# ============================================================================

Login With Data From Dictionary
    [Documentation]    Test login sử dụng data từ dictionary
    [Tags]    data-driven

    &{user1}=    Create Dictionary    email=valid@test.com    password=Pass123    expected=success
    &{user2}=    Create Dictionary    email=invalid@test.com    password=Pass123    expected=error
    &{user3}=    Create Dictionary    email=locked@test.com    password=Pass123    expected=locked

    @{test_users}=    Create List    ${user1}    ${user2}    ${user3}

    FOR    ${user}    IN    @{test_users}
        Log    Testing user: ${user}[email]
        # Verify Login With Credentials    ${user}[email]    ${user}[password]    ${user}[expected]
    END

# ============================================================================
# CÁCH 4: Data-Driven từ CSV File (dùng DataDriver library)
# ============================================================================
# Cần tạo file CSV: data/testdata/login_data.csv
# Nội dung file CSV:
# email,password,expected_result
# valid@test.com,Password123,success
# invalid@test.com,Password123,error

# Test case này sẽ tự động chạy với mỗi dòng trong CSV
Login Test From CSV
    [Documentation]    Test case được generate từ CSV file
    [Tags]    csv-driven
    [Template]    Verify Login With Credentials
    # Data sẽ được inject từ CSV file
    # Mỗi dòng CSV = 1 test case

# ============================================================================
# CÁCH 5: Boundary Value Testing
# ============================================================================

Password Length Boundary Test
    [Documentation]    Test các boundary values của password
    [Template]    Verify Password Validation

    # Min length = 6, Max length = 20

    # Password Length    Expected
    # Boundary: Min - 1
    12345               error       # 5 chars - dưới min
    # Boundary: Min
    123456              success     # 6 chars - min
    # Boundary: Min + 1
    1234567             success     # 7 chars - trên min
    # Boundary: Max - 1
    1234567890123456789    success  # 19 chars
    # Boundary: Max
    12345678901234567890   success  # 20 chars - max
    # Boundary: Max + 1
    123456789012345678901  error    # 21 chars - trên max

# ============================================================================
# CÁCH 6: Equivalence Partitioning
# ============================================================================

Email Format Validation Test
    [Documentation]    Test các equivalence classes của email
    [Template]    Verify Email Validation

    # Valid emails (1 đại diện cho mỗi class)
    user@domain.com          valid      # Standard format
    user.name@domain.com     valid      # With dot
    user+tag@domain.com      valid      # With plus

    # Invalid emails (1 đại diện cho mỗi class)
    userwithoutat.com        invalid    # Missing @
    user@                    invalid    # Missing domain
    @domain.com              invalid    # Missing local part
    user@domain              invalid    # Missing TLD
    user name@domain.com     invalid    # Contains space

*** Keywords ***
# ============================================================================
# TEST KEYWORDS
# ============================================================================

Verify Login With Credentials
    [Documentation]    Template keyword cho login test
    [Arguments]    ${email}    ${password}    ${expected_result}

    Log    ===== Testing Login =====
    Log    Email: ${email}
    Log    Password: ${password}
    Log    Expected: ${expected_result}

    # Thực hiện login
    # Open Application    ${APPIUM_SERVER}    ...
    # Input Text    ${LOGIN_EMAIL_INPUT}    ${email}
    # Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}
    # Click Element    ${LOGIN_BUTTON}

    # Verify kết quả
    IF    '${expected_result}' == 'success'
        Log    Should verify home page is displayed
        # Wait Until Element Is Visible    ${HOME_SCREEN}
    ELSE IF    '${expected_result}' == 'error'
        Log    Should verify error message is displayed
        # Wait Until Element Is Visible    ${LOGIN_ERROR}
    ELSE IF    '${expected_result}' == 'locked'
        Log    Should verify account locked message
    END

    # Cleanup
    # Close Application

Verify Password Validation
    [Documentation]    Template keyword cho password validation
    [Arguments]    ${password}    ${expected}

    Log    Testing password: ${password} (length: ${password.__len__()})
    Log    Expected result: ${expected}

    # Implement validation logic here

Verify Email Validation
    [Documentation]    Template keyword cho email validation
    [Arguments]    ${email}    ${expected}

    Log    Testing email: ${email}
    Log    Expected result: ${expected}

    # Implement validation logic here

# ============================================================================
# DATA HELPERS
# ============================================================================

Load Test Data From YAML
    [Documentation]    Load test data từ YAML file
    [Arguments]    ${file_path}

    # Cần thêm library: PyYAML
    # ${data}=    Evaluate    yaml.safe_load(open('${file_path}'))    yaml
    # RETURN    ${data}
    Log    Load data from: ${file_path}

Load Test Data From JSON
    [Documentation]    Load test data từ JSON file
    [Arguments]    ${file_path}

    # ${data}=    Evaluate    json.load(open('${file_path}'))    json
    # RETURN    ${data}
    Log    Load data from: ${file_path}

Generate Random Test Data
    [Documentation]    Generate random test data
    ${random_email}=    Generate Random String    8    [LOWER]
    ${email}=    Set Variable    ${random_email}@test.com
    ${random_pass}=    Generate Random String    10
    RETURN    ${email}    ${random_pass}
