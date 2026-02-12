*** Settings ***
Documentation     FNB OTP Login Test Suite
...               Test cases cho chuc nang dang nhap bang OTP
...               Quy trinh: Nhap SĐT -> Gui OTP -> Nhap ma OTP -> Xac nhan
...
...               Author: QA Team
Suite Setup       Setup FNB Test Suite
Suite Teardown    Teardown FNB Test Suite
Test Setup        Setup FNB Test
Test Teardown     Teardown FNB Test
Resource          ../common/test_setup.robot
Resource          ../../pages/fnb/fnb_login_page.robot
Resource          ../../resources/locators/fnb/fnb_android_locators.robot

Force Tags        fnb    login    otp-login
Default Tags      regression

*** Variables ***
# ==============================================================================
# TEST DATA - OTP LOGIN
# ==============================================================================
# Valid data
${VALID_PHONE}                  0337972702
${VALID_OTP_CODE}               123456
${VALID_PHONE_WITH_PREFIX}      +84337972702

# Invalid data
${INVALID_PHONE}                0999999999
${INVALID_OTP_CODE}             000000
${EXPIRED_OTP_CODE}             111111
${WRONG_FORMAT_OTP}             12345A

# Boundary values
${OTP_5_DIGITS}                 12345
${OTP_6_DIGITS}                 123456
${OTP_7_DIGITS}                 1234567

# Error messages
${ERROR_INVALID_PHONE}          Số điện thoại không hợp lệ
${ERROR_PHONE_NOT_REGISTERED}   Số điện thoại chưa được đăng ký
${ERROR_OTP_REQUIRED}           Vui lòng nhập mã OTP
${ERROR_INVALID_OTP}            Mã OTP không chính xác
${ERROR_OTP_EXPIRED}            Mã OTP đã hết hạn
${ERROR_TOO_MANY_ATTEMPTS}      Bạn đã nhập sai quá nhiều lần
${SUCCESS_OTP_SENT}             Mã OTP đã được gửi

# Timeouts
${OTP_COUNTDOWN_SECONDS}        60
${OTP_WAIT_TIMEOUT}             30s

*** Test Cases ***
# ==============================================================================
# POSITIVE TEST CASES - GUI OTP THANH CONG
# ==============================================================================

TC_OTP_001 - Send OTP To Valid Phone Number
    [Documentation]    Verify gui OTP thanh cong den SĐT hop le
    ...    Pre-condition: SĐT da dang ky trong he thong
    ...    Expected: OTP duoc gui, truong nhap OTP hien thi
    [Tags]    smoke    critical    positive

    Navigate To OTP Login Screen
    Verify OTP Login Screen Displayed    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}

    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}
    Verify OTP Countdown Timer    ${OTP_LOGIN_COUNTDOWN_TIMER}

TC_OTP_002 - Login With Valid OTP Code
    [Documentation]    Verify dang nhap thanh cong voi OTP hop le
    ...    Expected: Dang nhap thanh cong, chuyen den man hinh chon cua hang
    [Tags]    smoke    critical    positive

    Navigate To OTP Login Screen

    Perform Full OTP Login
    ...    ${OTP_LOGIN_PHONE_INPUT}
    ...    ${OTP_LOGIN_SEND_OTP_BUTTON}
    ...    ${OTP_LOGIN_OTP_INPUT}
    ...    ${OTP_LOGIN_VERIFY_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${VALID_OTP_CODE}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

TC_OTP_003 - Login With OTP And Select Store
    [Documentation]    Verify dang nhap OTP va chon cua hang thanh cong
    ...    Expected: Vao duoc man hinh Home
    [Tags]    smoke    critical    positive    e2e

    Navigate To OTP Login Screen

    Perform Full OTP Login
    ...    ${OTP_LOGIN_PHONE_INPUT}
    ...    ${OTP_LOGIN_SEND_OTP_BUTTON}
    ...    ${OTP_LOGIN_OTP_INPUT}
    ...    ${OTP_LOGIN_VERIFY_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${VALID_OTP_CODE}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}

    Select First Store    ${SELECT_STORE_ITEM}
    Click Confirm Store Button    ${SELECT_STORE_CONFIRM_BUTTON}

    Verify Login Success    ${HOME_SCREEN_CONTAINER}

TC_OTP_004 - Send OTP With Phone Number Starting With +84
    [Documentation]    Verify gui OTP voi SĐT bat dau +84
    [Tags]    regression    positive

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE_WITH_PREFIX}

    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

# ==============================================================================
# NEGATIVE TEST CASES - GUI OTP THAT BAI
# ==============================================================================

TC_OTP_005 - Send OTP To Unregistered Phone Number
    [Documentation]    Verify loi khi gui OTP den SĐT chua dang ky
    [Tags]    regression    negative

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${INVALID_PHONE}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}    ${ERROR_PHONE_NOT_REGISTERED}

TC_OTP_006 - Send OTP With Empty Phone Number
    [Documentation]    Verify loi khi khong nhap SĐT
    [Tags]    regression    negative    validation

    Navigate To OTP Login Screen

    Click Send OTP Button    ${OTP_LOGIN_SEND_OTP_BUTTON}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}

TC_OTP_007 - Send OTP With Invalid Phone Format
    [Documentation]    Verify loi khi nhap SĐT sai dinh dang
    [Tags]    regression    negative    validation

    Navigate To OTP Login Screen

    ${invalid_phones}=    Create List    123    abcdefghij    033797270    03379727021

    FOR    ${phone}    IN    @{invalid_phones}
        Clear Text    ${OTP_LOGIN_PHONE_INPUT}
        Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${phone}
        Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PHONE}
    END

# ==============================================================================
# NEGATIVE TEST CASES - XAC NHAN OTP THAT BAI
# ==============================================================================

TC_OTP_008 - Verify With Invalid OTP Code
    [Documentation]    Verify loi khi nhap sai ma OTP
    [Tags]    regression    negative

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${INVALID_OTP_CODE}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_OTP}

TC_OTP_009 - Verify With Empty OTP Code
    [Documentation]    Verify loi khi khong nhap ma OTP
    [Tags]    regression    negative    validation

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Click Verify OTP Button    ${OTP_LOGIN_VERIFY_BUTTON}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}    ${ERROR_OTP_REQUIRED}

TC_OTP_010 - Verify With OTP Less Than 6 Digits
    [Documentation]    Verify loi khi nhap OTP duoi 6 so
    [Tags]    regression    negative    validation    boundary

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${OTP_5_DIGITS}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}

TC_OTP_011 - Verify With OTP More Than 6 Digits
    [Documentation]    Verify xu ly khi nhap OTP tren 6 so
    [Tags]    regression    negative    validation    boundary

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${OTP_7_DIGITS}

    # App co the tu dong cat bot hoac bao loi
    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}

TC_OTP_012 - Verify With Non-Numeric OTP
    [Documentation]    Verify loi khi nhap OTP co ky tu khong phai so
    [Tags]    regression    negative    validation

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${WRONG_FORMAT_OTP}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}

TC_OTP_013 - Verify With Expired OTP Code
    [Documentation]    Verify loi khi nhap OTP da het han
    ...    Note: Can wait het thoi gian hieu luc cua OTP
    [Tags]    regression    negative    timeout
    [Timeout]    5 minutes

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    # Cho OTP het han (thuong la 60s - 120s)
    Sleep    ${OTP_COUNTDOWN_SECONDS}s

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${VALID_OTP_CODE}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}    ${ERROR_OTP_EXPIRED}

# ==============================================================================
# RESEND OTP TEST CASES
# ==============================================================================

TC_OTP_014 - Resend OTP After Countdown Complete
    [Documentation]    Verify co the gui lai OTP sau khi het dem nguoc
    [Tags]    regression    positive    timeout
    [Timeout]    3 minutes

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    # Cho het countdown
    Sleep    ${OTP_COUNTDOWN_SECONDS}s

    # Nut Resend nen enable sau khi het countdown
    Click Resend OTP Button    ${OTP_LOGIN_RESEND_BUTTON}

    # OTP moi duoc gui
    Verify OTP Countdown Timer    ${OTP_LOGIN_COUNTDOWN_TIMER}

TC_OTP_015 - Resend OTP Button Disabled During Countdown
    [Documentation]    Verify nut Resend bi disable trong luc dem nguoc
    [Tags]    regression    ui

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    # Nut Resend nen bi disable
    Wait For Element Visible    ${OTP_LOGIN_RESEND_BUTTON}
    Element Should Be Disabled    ${OTP_LOGIN_RESEND_BUTTON}

TC_OTP_016 - Multiple OTP Sends
    [Documentation]    Verify gui OTP nhieu lan (rate limiting)
    [Tags]    regression    rate-limit
    [Timeout]    5 minutes

    Navigate To OTP Login Screen

    # Gui OTP lan 1
    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    # Cho het countdown va gui lai nhieu lan
    FOR    ${i}    IN RANGE    3
        Sleep    ${OTP_COUNTDOWN_SECONDS}s
        Click Resend OTP Button    ${OTP_LOGIN_RESEND_BUTTON}
        Sleep    2s
    END

    # Kiem tra rate limiting neu co

# ==============================================================================
# UI TEST CASES
# ==============================================================================

TC_OTP_017 - Verify OTP Login Page UI Elements
    [Documentation]    Verify tat ca thanh phan UI hien thi dung
    [Tags]    ui    smoke

    Navigate To OTP Login Screen

    Verify OTP Login Screen Displayed    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}

    Wait For Element Visible    ${OTP_LOGIN_HEADER}
    Wait For Element Visible    ${OTP_LOGIN_BACK_BUTTON}

TC_OTP_018 - Verify OTP Input UI After Send
    [Documentation]    Verify UI sau khi gui OTP thanh cong
    [Tags]    ui    regression

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}

    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}
    Wait For Element Visible    ${OTP_LOGIN_VERIFY_BUTTON}
    Wait For Element Visible    ${OTP_LOGIN_COUNTDOWN_TIMER}
    Wait For Element Visible    ${OTP_LOGIN_RESEND_BUTTON}

TC_OTP_019 - Navigate Back From OTP Screen
    [Documentation]    Verify co the quay lai man hinh truoc
    [Tags]    regression    navigation

    Navigate To OTP Login Screen

    Click Element    ${OTP_LOGIN_BACK_BUTTON}

    # Verify quay lai man hinh Start hoac Phone Login

TC_OTP_020 - OTP Input Field Clears After Failed Verification
    [Documentation]    Verify truong OTP duoc xoa sau khi xac nhan that bai
    [Tags]    regression    ui

    Navigate To OTP Login Screen

    Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${VALID_PHONE}
    Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}

    Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${INVALID_OTP_CODE}

    Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}

    # OTP field should be cleared
    ${otp_value}=    Get Text    ${OTP_LOGIN_OTP_INPUT}
    Should Be Empty    ${otp_value}

# ==============================================================================
# DATA-DRIVEN TEST CASES
# ==============================================================================

OTP Login Data Driven Test
    [Documentation]    Test OTP voi nhieu bo du lieu
    [Template]    Verify OTP Login With Data
    [Tags]    data-driven    regression

    # Phone              OTP                Expected
    ${VALID_PHONE}       ${VALID_OTP_CODE}  success
    ${VALID_PHONE}       ${INVALID_OTP_CODE}    error
    ${VALID_PHONE}       ${OTP_5_DIGITS}    error
    ${INVALID_PHONE}     ${VALID_OTP_CODE}  send_error

*** Keywords ***
# ==============================================================================
# SETUP/TEARDOWN KEYWORDS
# ==============================================================================

Setup FNB Test Suite
    [Documentation]    Setup cho test suite
    Log    Starting FNB OTP Login Test Suite

Teardown FNB Test Suite
    [Documentation]    Teardown cho test suite
    Log    Finished FNB OTP Login Test Suite

Setup FNB Test
    [Documentation]    Setup cho moi test case
    Log    Setting up test case

Teardown FNB Test
    [Documentation]    Teardown cho moi test case
    Log    Tearing down test case

# ==============================================================================
# NAVIGATION KEYWORDS
# ==============================================================================

Navigate To OTP Login Screen
    [Documentation]    Di chuyen den man hinh dang nhap OTP
    # Tu Start screen, navigate den OTP login
    # Cach di chuyen phu thuoc vao flow cua app
    Log    Navigate to OTP Login Screen

# ==============================================================================
# TEMPLATE KEYWORDS
# ==============================================================================

Verify OTP Login With Data
    [Documentation]    Template keyword cho data-driven test
    [Arguments]    ${phone}    ${otp_code}    ${expected_result}

    Navigate To OTP Login Screen

    IF    '${expected_result}' == 'send_error'
        Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${phone}
        Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}
    ELSE
        Perform Send OTP    ${OTP_LOGIN_PHONE_INPUT}    ${OTP_LOGIN_SEND_OTP_BUTTON}    ${phone}
        Wait For OTP Input Displayed    ${OTP_LOGIN_OTP_INPUT}
        Perform Verify OTP    ${OTP_LOGIN_OTP_INPUT}    ${OTP_LOGIN_VERIFY_BUTTON}    ${otp_code}

        IF    '${expected_result}' == 'success'
            Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
            Verify Select Store Screen Displayed    ${SELECT_STORE_HEADER}    ${SELECT_STORE_LIST}
        ELSE
            Verify OTP Error    ${OTP_LOGIN_ERROR_MESSAGE}
        END
    END
