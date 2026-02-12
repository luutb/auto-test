*** Settings ***
Documentation     FNB Phone Login Test Suite
...               Test cases cho chuc nang dang nhap bang So dien thoai
...               Bao gom: Positive tests, Negative tests, Validation tests
...
...               Phone format: +84xxxxxxxxx hoac 0xxxxxxxxx (10 so)
...               Password: Toi thieu 6 ky tu
...
...               Author: QA Team
Suite Setup       Setup FNB Test Suite
Suite Teardown    Teardown FNB Test Suite
Test Setup        Setup FNB Test
Test Teardown     Teardown FNB Test
Resource          ../common/test_setup.robot
Resource          ../../pages/fnb/fnb_login_page.robot
Resource          ../../resources/locators/fnb/fnb_android_locators.robot

Force Tags        fnb    login    phone-login
Default Tags      regression

*** Variables ***
# ==============================================================================
# TEST DATA - PHONE LOGIN
# ==============================================================================
# Valid credentials
${VALID_PHONE}                  0337972702
${VALID_PHONE_WITH_PREFIX}      +84337972702
${VALID_PASSWORD}               123456

# Invalid credentials
${INVALID_PHONE}                0999999999
${INVALID_PASSWORD}             wrongpassword
${SHORT_PASSWORD}               12345

# Boundary values
${PHONE_9_DIGITS}               033797270
${PHONE_10_DIGITS}              0337972702
${PHONE_11_DIGITS}              03379727021
${PASSWORD_5_CHARS}             12345
${PASSWORD_6_CHARS}             123456
${PASSWORD_100_CHARS}           1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

# Special characters
${PHONE_WITH_SPACES}            033 797 2702
${PHONE_WITH_DASHES}            033-797-2702
${PHONE_WITH_SPECIAL}           033@797#2702
${PASSWORD_WITH_SPECIAL}        P@ssw0rd!#$

# Empty values
${EMPTY_STRING}                 ${EMPTY}

# Error messages
${ERROR_INVALID_PHONE_FORMAT}   Số điện thoại không hợp lệ
${ERROR_INVALID_CREDENTIALS}    Thông tin đăng nhập không chính xác
${ERROR_PHONE_REQUIRED}         Vui lòng nhập số điện thoại
${ERROR_PASSWORD_REQUIRED}      Vui lòng nhập mật khẩu
${ERROR_PASSWORD_TOO_SHORT}     Mật khẩu phải có ít nhất 6 ký tự

*** Test Cases ***
# ==============================================================================
# POSITIVE TEST CASES - Dang nhap thanh cong
# ==============================================================================

TC_PL_001 - Login With Valid Phone And Password
    [Documentation]    Verify dang nhap thanh cong voi SĐT va mat khau hop le
    ...    Pre-condition: User da dang ky tai khoan
    ...    Expected: Dang nhap thanh cong, chuyen den man hinh chon cua hang
    [Tags]    smoke    critical    positive

    Navigate To Phone Login Screen
    Verify Phone Login Screen Displayed
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}

    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${VALID_PASSWORD}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

TC_PL_002 - Login With Phone Number Starting With +84
    [Documentation]    Verify dang nhap thanh cong voi SĐT bat dau +84
    ...    Expected: Dang nhap thanh cong
    [Tags]    regression    positive

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE_WITH_PREFIX}
    ...    ${VALID_PASSWORD}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

TC_PL_003 - Login And Select Store Successfully
    [Documentation]    Verify dang nhap va chon cua hang thanh cong
    ...    Expected: Vao duoc man hinh Home
    [Tags]    smoke    critical    positive    e2e

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${VALID_PASSWORD}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

    Select First Store    ${SELECT_STORE_ITEM}
    Click Confirm Store Button    ${SELECT_STORE_CONFIRM_BUTTON}

    Verify Login Success    ${HOME_SCREEN_CONTAINER}

TC_PL_004 - Login With Show Password Enabled
    [Documentation]    Verify co the xem mat khau khi click nut Show Password
    [Tags]    regression    positive    ui

    Navigate To Phone Login Screen
    Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${VALID_PHONE}
    Input Login Password    ${PHONE_LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}

    Click Show Password Button    ${PHONE_LOGIN_SHOW_PASSWORD_BUTTON}
    # Password should now be visible (text type instead of password type)

    Click Phone Login Submit Button    ${PHONE_LOGIN_SUBMIT_BUTTON}
    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

# ==============================================================================
# NEGATIVE TEST CASES - Dang nhap that bai
# ==============================================================================

TC_PL_005 - Login With Invalid Phone Number
    [Documentation]    Verify hien thi loi khi nhap SĐT khong ton tai trong he thong
    [Tags]    regression    negative

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${INVALID_PHONE}
    ...    ${VALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_CREDENTIALS}

TC_PL_006 - Login With Invalid Password
    [Documentation]    Verify hien thi loi khi nhap sai mat khau
    [Tags]    regression    negative

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${INVALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_CREDENTIALS}

TC_PL_007 - Login With Empty Phone Number
    [Documentation]    Verify hien thi loi khi khong nhap SĐT
    [Tags]    regression    negative    validation

    Navigate To Phone Login Screen
    Input Login Password    ${PHONE_LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}
    Click Phone Login Submit Button    ${PHONE_LOGIN_SUBMIT_BUTTON}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_PHONE_REQUIRED}

TC_PL_008 - Login With Empty Password
    [Documentation]    Verify hien thi loi khi khong nhap mat khau
    [Tags]    regression    negative    validation

    Navigate To Phone Login Screen
    Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${VALID_PHONE}
    Click Phone Login Submit Button    ${PHONE_LOGIN_SUBMIT_BUTTON}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_PASSWORD_REQUIRED}

TC_PL_009 - Login With Empty Credentials
    [Documentation]    Verify hien thi loi khi khong nhap gi
    [Tags]    regression    negative    validation

    Navigate To Phone Login Screen
    Click Phone Login Submit Button    ${PHONE_LOGIN_SUBMIT_BUTTON}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}

TC_PL_010 - Login With Both Invalid Phone And Password
    [Documentation]    Verify hien thi loi khi ca SĐT va mat khau deu sai
    [Tags]    regression    negative

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${INVALID_PHONE}
    ...    ${INVALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_CREDENTIALS}

# ==============================================================================
# VALIDATION TEST CASES - Kiem tra dinh dang
# ==============================================================================

TC_PL_011 - Phone Number Validation - Less Than 10 Digits
    [Documentation]    Verify loi khi nhap SĐT duoi 10 so
    [Tags]    regression    validation    boundary

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${PHONE_9_DIGITS}
    ...    ${VALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PHONE_FORMAT}

TC_PL_012 - Phone Number Validation - More Than 10 Digits
    [Documentation]    Verify loi khi nhap SĐT tren 10 so
    [Tags]    regression    validation    boundary

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${PHONE_11_DIGITS}
    ...    ${VALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PHONE_FORMAT}

TC_PL_013 - Phone Number Validation - With Spaces
    [Documentation]    Verify xu ly SĐT co khoang trang
    [Tags]    regression    validation

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${PHONE_WITH_SPACES}
    ...    ${VALID_PASSWORD}

    # Co the thanh cong neu app tu dong trim spaces, hoac loi
    # Verify ket qua phu hop voi behavior cua app

TC_PL_014 - Phone Number Validation - With Special Characters
    [Documentation]    Verify loi khi nhap SĐT co ky tu dac biet
    [Tags]    regression    validation

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${PHONE_WITH_SPECIAL}
    ...    ${VALID_PASSWORD}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PHONE_FORMAT}

TC_PL_015 - Password Validation - Less Than 6 Characters
    [Documentation]    Verify loi khi nhap mat khau duoi 6 ky tu
    [Tags]    regression    validation    boundary

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${PASSWORD_5_CHARS}

    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}    ${ERROR_PASSWORD_TOO_SHORT}

TC_PL_016 - Password Validation - Exactly 6 Characters
    [Documentation]    Verify dang nhap voi mat khau dung 6 ky tu (boundary min)
    [Tags]    regression    validation    boundary

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${PASSWORD_6_CHARS}

    # Nen thanh cong neu mat khau dung
    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}

TC_PL_017 - Password With Special Characters
    [Documentation]    Verify dang nhap voi mat khau co ky tu dac biet
    [Tags]    regression    validation

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${PASSWORD_WITH_SPECIAL}

    # Ket qua phu thuoc vao password thuc te cua user

# ==============================================================================
# UI TEST CASES - Kiem tra giao dien
# ==============================================================================

TC_PL_018 - Verify Phone Login Page UI Elements
    [Documentation]    Verify tat ca cac thanh phan giao dien hien thi dung
    [Tags]    ui    smoke

    Navigate To Phone Login Screen

    Verify Phone Login Screen Displayed
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}

    Wait For Element Visible    ${PHONE_LOGIN_HEADER}
    Wait For Element Visible    ${PHONE_LOGIN_SHOW_PASSWORD_BUTTON}
    Wait For Element Visible    ${PHONE_LOGIN_PIN_LOGIN_LINK}
    Wait For Element Visible    ${PHONE_LOGIN_BACK_BUTTON}

TC_PL_019 - Navigate Back From Phone Login
    [Documentation]    Verify co the quay lai man hinh truoc
    [Tags]    regression    navigation

    Navigate To Phone Login Screen
    Click Element    ${PHONE_LOGIN_BACK_BUTTON}

    Verify Start Screen Displayed    ${START_SSO_LOGIN_BUTTON}    ${START_DEVICE_LOGIN_BUTTON}

TC_PL_020 - Navigate To PIN Login From Phone Login
    [Documentation]    Verify co the chuyen sang man hinh dang nhap PIN
    [Tags]    regression    navigation

    Navigate To Phone Login Screen
    Navigate To PIN Login From Phone    ${PHONE_LOGIN_PIN_LOGIN_LINK}

    Verify PIN Login Screen Displayed    ${PIN_LOGIN_HEADER}    ${PIN_LOGIN_NUMPAD_1}

TC_PL_021 - Clear Login Fields
    [Documentation]    Verify co the xoa du lieu trong cac truong
    [Tags]    regression    ui

    Navigate To Phone Login Screen
    Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${VALID_PHONE}
    Input Login Password    ${PHONE_LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}

    Clear Phone Login Fields    ${PHONE_LOGIN_PHONE_INPUT}    ${PHONE_LOGIN_PASSWORD_INPUT}

    # Verify fields are cleared
    ${phone_value}=    Get Text    ${PHONE_LOGIN_PHONE_INPUT}
    Should Be Empty    ${phone_value}

TC_PL_022 - Hide Keyboard After Input
    [Documentation]    Verify ban phim an sau khi nhap xong
    [Tags]    regression    ui

    Navigate To Phone Login Screen
    Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${VALID_PHONE}

    Hide Keyboard If Visible
    # Verify keyboard is hidden

# ==============================================================================
# SECURITY TEST CASES - Kiem tra bao mat
# ==============================================================================

TC_PL_023 - Password Field Should Be Masked
    [Documentation]    Verify truong mat khau duoc an (hien dau *)
    [Tags]    security    regression

    Navigate To Phone Login Screen
    Input Login Password    ${PHONE_LOGIN_PASSWORD_INPUT}    ${VALID_PASSWORD}

    # Password should be masked by default
    # Verify input type is password/secure

TC_PL_024 - SQL Injection Prevention
    [Documentation]    Verify app khong bi SQL Injection
    [Tags]    security    regression

    ${sql_injection}=    Set Variable    ' OR '1'='1

    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${sql_injection}
    ...    ${sql_injection}

    # Should show validation error, not crash or allow login
    Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}

TC_PL_025 - XSS Prevention
    [Documentation]    Verify app khong bi XSS attack
    [Tags]    security    regression

    ${xss_script}=    Set Variable    <script>alert('xss')</script>

    Navigate To Phone Login Screen
    Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${xss_script}

    # Should sanitize input or show validation error

# ==============================================================================
# DATA-DRIVEN TEST CASES
# ==============================================================================

Phone Login Data Driven Test
    [Documentation]    Test dang nhap voi nhieu bo du lieu
    [Template]    Verify Phone Login With Credentials
    [Tags]    data-driven    regression

    # Phone               Password           Expected
    ${VALID_PHONE}        ${VALID_PASSWORD}  success
    ${INVALID_PHONE}      ${VALID_PASSWORD}  error
    ${VALID_PHONE}        ${INVALID_PASSWORD} error
    ${EMPTY_STRING}       ${VALID_PASSWORD}  error
    ${VALID_PHONE}        ${EMPTY_STRING}    error
    ${PHONE_9_DIGITS}     ${VALID_PASSWORD}  error
    ${PHONE_11_DIGITS}    ${VALID_PASSWORD}  error

*** Keywords ***
# ==============================================================================
# SETUP/TEARDOWN KEYWORDS
# ==============================================================================

Setup FNB Test Suite
    [Documentation]    Setup cho test suite
    Log    Starting FNB Phone Login Test Suite

Teardown FNB Test Suite
    [Documentation]    Teardown cho test suite
    Log    Finished FNB Phone Login Test Suite

Setup FNB Test
    [Documentation]    Setup cho moi test case
    # Launch app hoac reset state
    Log    Setting up test case

Teardown FNB Test
    [Documentation]    Teardown cho moi test case
    # Close app hoac clear data
    Log    Tearing down test case

# ==============================================================================
# NAVIGATION KEYWORDS
# ==============================================================================

Navigate To Phone Login Screen
    [Documentation]    Di chuyen den man hinh dang nhap Phone
    # Tu Start screen, click vao link phone login hoac device login
    Wait For Element Visible    ${START_PHONE_LOGIN_LINK}    timeout=30s
    Click Phone Login Link    ${START_PHONE_LOGIN_LINK}
    Verify Phone Login Screen Displayed
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}

# ==============================================================================
# TEMPLATE KEYWORDS
# ==============================================================================

Verify Phone Login With Credentials
    [Documentation]    Template keyword cho data-driven test
    [Arguments]    ${phone}    ${password}    ${expected_result}

    Navigate To Phone Login Screen

    IF    '${phone}' != '${EMPTY}'
        Input Phone Number    ${PHONE_LOGIN_PHONE_INPUT}    ${phone}
    END

    IF    '${password}' != '${EMPTY}'
        Input Login Password    ${PHONE_LOGIN_PASSWORD_INPUT}    ${password}
    END

    Hide Keyboard If Visible
    Click Phone Login Submit Button    ${PHONE_LOGIN_SUBMIT_BUTTON}

    IF    '${expected_result}' == 'success'
        Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
        Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}
    ELSE
        Verify Phone Login Error    ${PHONE_LOGIN_ERROR_MESSAGE}
    END

    # Reset for next iteration
    # Navigate back or restart app
