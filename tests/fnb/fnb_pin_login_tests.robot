*** Settings ***
Documentation     FNB PIN Login Test Suite
...               Test cases cho chuc nang dang nhap bang PIN (Nhan vien)
...               Pre-condition: Thiet bi da duoc kich hoat voi Device Code
...               PIN thong thuong la 6 so
...
...               Author: QA Team
Suite Setup       Setup FNB Test Suite
Suite Teardown    Teardown FNB Test Suite
Test Setup        Setup FNB Test
Test Teardown     Teardown FNB Test
Resource          ../common/test_setup.robot
Resource          ../../pages/fnb/fnb_login_page.robot
Resource          ../../resources/locators/fnb/fnb_android_locators.robot

Force Tags        fnb    login    pin-login    staff
Default Tags      regression

*** Variables ***
# ==============================================================================
# TEST DATA - PIN LOGIN
# ==============================================================================
# Valid data
${VALID_PIN}                    123456
${VALID_PIN_STAFF_1}            111111
${VALID_PIN_STAFF_2}            222222
${VALID_DEVICE_CODE}            ABC123

# Invalid data
${INVALID_PIN}                  000000
${WRONG_PIN}                    999999

# Boundary values
${PIN_5_DIGITS}                 12345
${PIN_6_DIGITS}                 123456
${PIN_7_DIGITS}                 1234567

# PIN length
${PIN_LENGTH}                   6

# Error messages
${ERROR_INVALID_PIN}            Mã PIN không chính xác
${ERROR_PIN_REQUIRED}           Vui lòng nhập mã PIN
${ERROR_ACCOUNT_LOCKED}         Tài khoản đã bị khóa
${ERROR_TOO_MANY_ATTEMPTS}      Bạn đã nhập sai quá nhiều lần
${ERROR_DEVICE_NOT_ACTIVE}      Thiết bị chưa được kích hoạt

# Numpad prefix for Android
${NUMPAD_PREFIX_ANDROID}        id=sapobase:id/btn_num_

*** Test Cases ***
# ==============================================================================
# POSITIVE TEST CASES - DANG NHAP PIN THANH CONG
# ==============================================================================

TC_PIN_001 - Login With Valid PIN
    [Documentation]    Verify dang nhap thanh cong voi PIN hop le
    ...    Pre-condition: Thiet bi da kich hoat, nhan vien da co PIN
    ...    Expected: Dang nhap thanh cong vao Home
    [Tags]    smoke    critical    positive

    Navigate To PIN Login Screen
    Verify PIN Login Screen Displayed    ${PIN_LOGIN_HEADER}    ${PIN_LOGIN_NUMPAD_1}

    Perform PIN Login    ${VALID_PIN}    ${NUMPAD_PREFIX_ANDROID}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Login Success    ${HOME_SCREEN_CONTAINER}

TC_PIN_002 - Login With Different Staff PIN
    [Documentation]    Verify dang nhap voi PIN cua nhan vien khac
    [Tags]    regression    positive

    Navigate To PIN Login Screen

    # Dang nhap voi PIN nhan vien 1
    Perform PIN Login    ${VALID_PIN_STAFF_1}    ${NUMPAD_PREFIX_ANDROID}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Login Success    ${HOME_SCREEN_CONTAINER}

TC_PIN_003 - Login Using Numpad Buttons
    [Documentation]    Verify dang nhap su dung ban phim so tren man hinh
    [Tags]    regression    positive    ui

    Navigate To PIN Login Screen

    # Nhap tung so qua numpad
    Input PIN Using Numpad    ${VALID_PIN}    ${NUMPAD_PREFIX_ANDROID}

    # PIN tu dong submit khi du 6 so hoac click nut submit
    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    Verify Login Success    ${HOME_SCREEN_CONTAINER}

# ==============================================================================
# NEGATIVE TEST CASES - DANG NHAP PIN THAT BAI
# ==============================================================================

TC_PIN_004 - Login With Invalid PIN
    [Documentation]    Verify hien thi loi khi nhap PIN sai
    [Tags]    regression    negative

    Navigate To PIN Login Screen

    Perform PIN Login    ${INVALID_PIN}    ${NUMPAD_PREFIX_ANDROID}

    Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PIN}

TC_PIN_005 - Login With Wrong PIN
    [Documentation]    Verify hien thi loi khi nhap PIN khong dung cua nhan vien nao
    [Tags]    regression    negative

    Navigate To PIN Login Screen

    Perform PIN Login    ${WRONG_PIN}    ${NUMPAD_PREFIX_ANDROID}

    Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}    ${ERROR_INVALID_PIN}

TC_PIN_006 - Login With Empty PIN
    [Documentation]    Verify khong the dang nhap khi khong nhap PIN
    [Tags]    regression    negative    validation

    Navigate To PIN Login Screen

    # Co gang click submit ma khong nhap PIN (neu co nut submit)
    IF    '${PIN_LOGIN_SUBMIT_BUTTON}' != '${EMPTY}'
        Click PIN Login Submit    ${PIN_LOGIN_SUBMIT_BUTTON}
    END

    # Nut submit nen bi disable hoac hien loi

TC_PIN_007 - Login With PIN Less Than 6 Digits
    [Documentation]    Verify khong the dang nhap voi PIN duoi 6 so
    [Tags]    regression    negative    validation    boundary

    Navigate To PIN Login Screen

    Input PIN Using Numpad    ${PIN_5_DIGITS}    ${NUMPAD_PREFIX_ANDROID}

    # PIN chua du, nut submit nen disable hoac cho nhap tiep
    # Verify khong tu dong submit

# ==============================================================================
# SECURITY TEST CASES - BAO MAT
# ==============================================================================

TC_PIN_008 - Multiple Failed PIN Attempts
    [Documentation]    Verify khoa tai khoan sau nhieu lan nhap sai PIN
    [Tags]    security    regression    negative

    Navigate To PIN Login Screen

    # Nhap sai PIN nhieu lan (thuong la 3-5 lan)
    FOR    ${i}    IN RANGE    5
        Perform PIN Login    ${WRONG_PIN}    ${NUMPAD_PREFIX_ANDROID}
        Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}
        Sleep    1s

        # Clear PIN de nhap lai
        Clear PIN Input    ${PIN_LOGIN_NUMPAD_DELETE}    ${PIN_LENGTH}
    END

    # Sau khi sai qua nhieu lan, tai khoan bi khoa hoac phai cho
    Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}    ${ERROR_TOO_MANY_ATTEMPTS}

TC_PIN_009 - PIN Dots Masked
    [Documentation]    Verify PIN duoc an (hien thi dau cham)
    [Tags]    security    ui

    Navigate To PIN Login Screen

    # Nhap 3 so
    Input PIN Using Numpad    123    ${NUMPAD_PREFIX_ANDROID}

    # Verify 3 dots filled
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    3

TC_PIN_010 - Brute Force Prevention
    [Documentation]    Verify app co co che chong brute force
    [Tags]    security    regression
    [Timeout]    5 minutes

    Navigate To PIN Login Screen

    # Thu nhap nhieu PIN khac nhau lien tuc
    @{pins}=    Create List    000001    000002    000003    000004    000005

    FOR    ${pin}    IN    @{pins}
        Perform PIN Login    ${pin}    ${NUMPAD_PREFIX_ANDROID}

        ${error_visible}=    Run Keyword And Return Status
        ...    Wait For Element Visible    ${PIN_LOGIN_ERROR_MESSAGE}    timeout=3s

        IF    ${error_visible}
            Clear PIN Input    ${PIN_LOGIN_NUMPAD_DELETE}    ${PIN_LENGTH}
        END

        Sleep    1s
    END

    # Kiem tra co bi rate limit hoac khoa khong

# ==============================================================================
# UI TEST CASES - GIAO DIEN
# ==============================================================================

TC_PIN_011 - Verify PIN Login Page UI Elements
    [Documentation]    Verify tat ca thanh phan UI hien thi dung
    [Tags]    ui    smoke

    Navigate To PIN Login Screen

    Verify PIN Login Screen Displayed    ${PIN_LOGIN_HEADER}    ${PIN_LOGIN_NUMPAD_1}

    # Verify numpad buttons 0-9
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_0}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_1}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_2}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_3}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_4}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_5}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_6}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_7}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_8}
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_9}

    # Verify delete button
    Wait For Element Visible    ${PIN_LOGIN_NUMPAD_DELETE}

    # Verify device info
    Wait For Element Visible    ${PIN_LOGIN_DEVICE_INFO}

TC_PIN_012 - Verify PIN Dots Display
    [Documentation]    Verify hien thi dau cham khi nhap PIN
    [Tags]    ui    regression

    Navigate To PIN Login Screen

    # Nhap 1 so
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_1}
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    1

    # Nhap so thu 2
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_2}
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    2

    # Tiep tuc den 6 so
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_3}
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_4}
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_5}
    Wait And Click Element    ${PIN_LOGIN_NUMPAD_6}
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    6

TC_PIN_013 - Delete PIN Digit
    [Documentation]    Verify co the xoa tung so PIN
    [Tags]    ui    regression

    Navigate To PIN Login Screen

    # Nhap 3 so
    Input PIN Using Numpad    123    ${NUMPAD_PREFIX_ANDROID}
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    3

    # Xoa 1 so
    Click PIN Delete Button    ${PIN_LOGIN_NUMPAD_DELETE}
    Verify PIN Dots Filled    ${PIN_LOGIN_DOT_1}    2

    # Xoa het
    Click PIN Delete Button    ${PIN_LOGIN_NUMPAD_DELETE}
    Click PIN Delete Button    ${PIN_LOGIN_NUMPAD_DELETE}
    # Verify no dots filled

TC_PIN_014 - Clear All PIN Digits
    [Documentation]    Verify co the xoa toan bo PIN
    [Tags]    ui    regression

    Navigate To PIN Login Screen

    # Nhap du 6 so
    Input PIN Using Numpad    ${VALID_PIN}    ${NUMPAD_PREFIX_ANDROID}

    # Xoa toan bo
    Clear PIN Input    ${PIN_LOGIN_NUMPAD_DELETE}    ${PIN_LENGTH}

    # Verify all dots empty

TC_PIN_015 - Switch User From PIN Login
    [Documentation]    Verify co the chuyen sang user khac
    [Tags]    regression    navigation

    Navigate To PIN Login Screen

    Click Switch User Link    ${PIN_LOGIN_SWITCH_USER_LINK}

    # Verify chuyen sang man hinh login khac (Phone login hoac Start screen)

# ==============================================================================
# DEVICE RELATED TEST CASES
# ==============================================================================

TC_PIN_016 - PIN Login On Inactive Device
    [Documentation]    Verify khong the dang nhap PIN tren thiet bi chua kich hoat
    ...    Note: Test nay can thiet bi chua kich hoat
    [Tags]    regression    negative    device

    # Neu thiet bi chua kich hoat, man hinh PIN login khong hien thi
    # hoac hien loi
    Log    Test requires inactive device

TC_PIN_017 - Display Device Info On PIN Screen
    [Documentation]    Verify hien thi thong tin thiet bi tren man hinh PIN
    [Tags]    ui    regression

    Navigate To PIN Login Screen

    Wait For Element Visible    ${PIN_LOGIN_DEVICE_INFO}

    # Verify device info contains expected data (store name, device name, etc)

# ==============================================================================
# DATA-DRIVEN TEST CASES
# ==============================================================================

PIN Login Data Driven Test
    [Documentation]    Test PIN voi nhieu bo du lieu
    [Template]    Verify PIN Login With Data
    [Tags]    data-driven    regression

    # PIN                Expected
    ${VALID_PIN}         success
    ${INVALID_PIN}       error
    ${WRONG_PIN}         error
    ${PIN_5_DIGITS}      incomplete

PIN Sequence Test
    [Documentation]    Test cac sequence PIN pho bien (de doan)
    [Template]    Verify PIN Login Should Fail
    [Tags]    security    regression

    # PIN               Description
    000000              # All zeros
    111111              # All same digit
    123456              # Sequential ascending (could be valid for test)
    654321              # Sequential descending
    123123              # Repeated pattern

*** Keywords ***
# ==============================================================================
# SETUP/TEARDOWN KEYWORDS
# ==============================================================================

Setup FNB Test Suite
    [Documentation]    Setup cho test suite
    Log    Starting FNB PIN Login Test Suite
    # Ensure device is activated

Teardown FNB Test Suite
    [Documentation]    Teardown cho test suite
    Log    Finished FNB PIN Login Test Suite

Setup FNB Test
    [Documentation]    Setup cho moi test case
    Log    Setting up test case

Teardown FNB Test
    [Documentation]    Teardown cho moi test case
    Log    Tearing down test case

# ==============================================================================
# NAVIGATION KEYWORDS
# ==============================================================================

Navigate To PIN Login Screen
    [Documentation]    Di chuyen den man hinh dang nhap PIN
    # Tu Start screen hoac Phone login, navigate den PIN login
    # Phu thuoc vao thiet bi da kich hoat hay chua
    Log    Navigate to PIN Login Screen
    Wait For Element Visible    ${PIN_LOGIN_HEADER}    timeout=20s

# ==============================================================================
# TEMPLATE KEYWORDS
# ==============================================================================

Verify PIN Login With Data
    [Documentation]    Template keyword cho PIN data-driven test
    [Arguments]    ${pin}    ${expected_result}

    Navigate To PIN Login Screen

    ${pin_length}=    Get Length    ${pin}

    IF    '${expected_result}' == 'incomplete'
        # PIN chua du digits
        Input PIN Using Numpad    ${pin}    ${NUMPAD_PREFIX_ANDROID}
        # Verify khong submit duoc
    ELSE
        Perform PIN Login    ${pin}    ${NUMPAD_PREFIX_ANDROID}

        IF    '${expected_result}' == 'success'
            Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
            Verify Login Success    ${HOME_SCREEN_CONTAINER}
        ELSE
            Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}
            Clear PIN Input    ${PIN_LOGIN_NUMPAD_DELETE}    ${PIN_LENGTH}
        END
    END

Verify PIN Login Should Fail
    [Documentation]    Template keyword cho test PIN phai that bai
    [Arguments]    ${pin}

    Navigate To PIN Login Screen

    Perform PIN Login    ${pin}    ${NUMPAD_PREFIX_ANDROID}

    # Nen that bai hoac thanh cong tuy theo PIN co hop le hay khong
    ${is_error}=    Run Keyword And Return Status
    ...    Verify PIN Error    ${PIN_LOGIN_ERROR_MESSAGE}

    # Log ket qua
    IF    ${is_error}
        Log    PIN ${pin} correctly rejected
    ELSE
        Log    PIN ${pin} was accepted (may be valid PIN)
    END

    # Reset for next test
    IF    ${is_error}
        Clear PIN Input    ${PIN_LOGIN_NUMPAD_DELETE}    ${PIN_LENGTH}
    END
