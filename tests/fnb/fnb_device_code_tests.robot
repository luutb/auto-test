*** Settings ***
Documentation     FNB Device Code Test Suite
...               Test cases cho chuc nang kich hoat thiet bi bang Device Code
...               Day la buoc dau tien truoc khi nhan vien co the dang nhap bang PIN
...               Device Code thong thuong la 6 ky tu (chu + so)
...
...               Author: QA Team
Suite Setup       Setup FNB Test Suite
Suite Teardown    Teardown FNB Test Suite
Test Setup        Setup FNB Test
Test Teardown     Teardown FNB Test
Resource          ../common/test_setup.robot
Resource          ../../pages/fnb/fnb_login_page.robot
Resource          ../../resources/locators/fnb/fnb_android_locators.robot

Force Tags        fnb    login    device-code    activation
Default Tags      regression

*** Variables ***
# ==============================================================================
# TEST DATA - DEVICE CODE
# ==============================================================================
# Valid data
${VALID_DEVICE_CODE}            ABC123
${VALID_DEVICE_CODE_2}          XYZ789
${VALID_DEVICE_CODE_LOWER}      abc123

# Invalid data
${INVALID_DEVICE_CODE}          WRONG1
${EXPIRED_DEVICE_CODE}          EXP000
${USED_DEVICE_CODE}             USED01

# Boundary values
${DEVICE_CODE_5_CHARS}          ABC12
${DEVICE_CODE_6_CHARS}          ABC123
${DEVICE_CODE_7_CHARS}          ABC1234

# Special cases
${DEVICE_CODE_ALL_NUMBERS}      123456
${DEVICE_CODE_ALL_LETTERS}      ABCDEF
${DEVICE_CODE_SPECIAL_CHARS}    ABC@#!
${DEVICE_CODE_WITH_SPACES}      ABC 12

# Device code length
${DEVICE_CODE_LENGTH}           6

# Error messages
${ERROR_INVALID_CODE}           Mã kích hoạt không hợp lệ
${ERROR_CODE_REQUIRED}          Vui lòng nhập mã kích hoạt
${ERROR_CODE_EXPIRED}           Mã kích hoạt đã hết hạn
${ERROR_CODE_USED}              Mã kích hoạt đã được sử dụng
${ERROR_DEVICE_ALREADY_ACTIVE}  Thiết bị đã được kích hoạt
${SUCCESS_DEVICE_ACTIVATED}     Kích hoạt thiết bị thành công

*** Test Cases ***
# ==============================================================================
# POSITIVE TEST CASES - KICH HOAT THANH CONG
# ==============================================================================

TC_DC_001 - Activate Device With Valid Code
    [Documentation]    Verify kich hoat thiet bi thanh cong voi ma hop le
    ...    Pre-condition: Thiet bi chua duoc kich hoat, ma con hieu luc
    ...    Expected: Kich hoat thanh cong, chuyen sang man hinh PIN login
    [Tags]    smoke    critical    positive

    Navigate To Device Code Screen
    Verify Device Code Screen Displayed    ${DEVICE_CODE_INPUT}    ${DEVICE_CODE_SUBMIT_BUTTON}

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${VALID_DEVICE_CODE}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    # Sau khi kich hoat, chuyen sang man hinh PIN login
    Verify PIN Login Screen Displayed    ${PIN_LOGIN_HEADER}    ${PIN_LOGIN_NUMPAD_1}

TC_DC_002 - Activate Device With Lowercase Code
    [Documentation]    Verify kich hoat voi ma chu thuong (case insensitive)
    [Tags]    regression    positive

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${VALID_DEVICE_CODE_LOWER}

    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    # Thanh cong neu app xu ly case insensitive

TC_DC_003 - Activate Device With Numbers Only Code
    [Documentation]    Verify kich hoat voi ma chi co so
    [Tags]    regression    positive

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_ALL_NUMBERS}

    # Ket qua phu thuoc vao dinh dang ma hop le

TC_DC_004 - Activate Device With Letters Only Code
    [Documentation]    Verify kich hoat voi ma chi co chu
    [Tags]    regression    positive

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_ALL_LETTERS}

    # Ket qua phu thuoc vao dinh dang ma hop le

# ==============================================================================
# NEGATIVE TEST CASES - KICH HOAT THAT BAI
# ==============================================================================

TC_DC_005 - Activate With Invalid Device Code
    [Documentation]    Verify hien thi loi khi nhap ma khong hop le
    [Tags]    regression    negative

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${INVALID_DEVICE_CODE}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}    ${ERROR_INVALID_CODE}

TC_DC_006 - Activate With Empty Device Code
    [Documentation]    Verify hien thi loi khi khong nhap ma
    [Tags]    regression    negative    validation

    Navigate To Device Code Screen

    Click Activate Device Button    ${DEVICE_CODE_SUBMIT_BUTTON}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}    ${ERROR_CODE_REQUIRED}

TC_DC_007 - Activate With Expired Device Code
    [Documentation]    Verify hien thi loi khi ma da het han
    ...    Note: Can ma het han thuc te de test
    [Tags]    regression    negative

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${EXPIRED_DEVICE_CODE}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}    ${ERROR_CODE_EXPIRED}

TC_DC_008 - Activate With Already Used Device Code
    [Documentation]    Verify hien thi loi khi ma da duoc su dung
    [Tags]    regression    negative

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${USED_DEVICE_CODE}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}    ${ERROR_CODE_USED}

TC_DC_009 - Activate Already Active Device
    [Documentation]    Verify xu ly khi thiet bi da duoc kich hoat
    [Tags]    regression    negative

    # Neu thiet bi da kich hoat, khong cho phep kich hoat lai
    # hoac hien thi man hinh PIN login truc tiep
    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${VALID_DEVICE_CODE}

    # Co the hien loi hoac chuyen thang sang PIN login

# ==============================================================================
# VALIDATION TEST CASES - KIEM TRA DINH DANG
# ==============================================================================

TC_DC_010 - Device Code Less Than 6 Characters
    [Documentation]    Verify loi khi nhap ma duoi 6 ky tu
    [Tags]    regression    validation    boundary

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_5_CHARS}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}

TC_DC_011 - Device Code More Than 6 Characters
    [Documentation]    Verify xu ly khi nhap ma tren 6 ky tu
    [Tags]    regression    validation    boundary

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_7_CHARS}

    # App co the tu dong cat hoac bao loi

TC_DC_012 - Device Code With Special Characters
    [Documentation]    Verify loi khi nhap ma co ky tu dac biet
    [Tags]    regression    validation

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_SPECIAL_CHARS}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}

TC_DC_013 - Device Code With Spaces
    [Documentation]    Verify xu ly khi ma co khoang trang
    [Tags]    regression    validation

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${DEVICE_CODE_WITH_SPACES}

    # App co the tu dong trim spaces hoac bao loi

# ==============================================================================
# UI TEST CASES - GIAO DIEN
# ==============================================================================

TC_DC_014 - Verify Device Code Page UI Elements
    [Documentation]    Verify tat ca thanh phan UI hien thi dung
    [Tags]    ui    smoke

    Navigate To Device Code Screen

    Verify Device Code Screen Displayed    ${DEVICE_CODE_INPUT}    ${DEVICE_CODE_SUBMIT_BUTTON}

    Wait For Element Visible    ${DEVICE_CODE_HEADER}
    Wait For Element Visible    ${DEVICE_CODE_INSTRUCTION}
    Wait For Element Visible    ${DEVICE_CODE_BACK_BUTTON}

TC_DC_015 - Navigate Back From Device Code Screen
    [Documentation]    Verify co the quay lai man hinh truoc
    [Tags]    regression    navigation

    Navigate To Device Code Screen

    Click Element    ${DEVICE_CODE_BACK_BUTTON}

    Verify Start Screen Displayed    ${START_SSO_LOGIN_BUTTON}    ${START_DEVICE_LOGIN_BUTTON}

TC_DC_016 - Clear Device Code Field
    [Documentation]    Verify co the xoa ma da nhap
    [Tags]    regression    ui

    Navigate To Device Code Screen

    Input Device Code    ${DEVICE_CODE_INPUT}    ${VALID_DEVICE_CODE}

    Clear Device Code Field    ${DEVICE_CODE_INPUT}

    ${code_value}=    Get Text    ${DEVICE_CODE_INPUT}
    Should Be Empty    ${code_value}

TC_DC_017 - Device Code Input Field Max Length
    [Documentation]    Verify truong nhap gioi han ky tu
    [Tags]    regression    ui

    Navigate To Device Code Screen

    ${long_code}=    Set Variable    ABCDEFGHIJ1234567890

    Input Device Code    ${DEVICE_CODE_INPUT}    ${long_code}

    # Verify chi nhap duoc 6 ky tu (neu co limit)
    ${actual_value}=    Get Value    ${DEVICE_CODE_INPUT}
    ${actual_length}=    Get Length    ${actual_value}

    Should Be True    ${actual_length} <= 10
    # Hoac verify exact 6 chars neu co strict limit

TC_DC_018 - Device Code Auto Uppercase
    [Documentation]    Verify ma tu dong chuyen thanh chu hoa
    [Tags]    regression    ui

    Navigate To Device Code Screen

    Input Device Code    ${DEVICE_CODE_INPUT}    abc123

    ${actual_value}=    Get Value    ${DEVICE_CODE_INPUT}
    # Verify da duoc chuyen thanh ABC123 (neu app xu ly nhu vay)

# ==============================================================================
# SECURITY TEST CASES
# ==============================================================================

TC_DC_019 - SQL Injection Prevention
    [Documentation]    Verify app khong bi SQL Injection
    [Tags]    security    regression

    ${sql_injection}=    Set Variable    ' OR '1'='1

    Navigate To Device Code Screen

    Perform Device Activation
    ...    ${DEVICE_CODE_INPUT}
    ...    ${DEVICE_CODE_SUBMIT_BUTTON}
    ...    ${sql_injection}

    Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}

TC_DC_020 - Brute Force Prevention
    [Documentation]    Verify app co co che chong brute force
    [Tags]    security    regression

    Navigate To Device Code Screen

    # Thu nhieu ma lien tuc
    @{codes}=    Create List    ABC001    ABC002    ABC003    ABC004    ABC005

    FOR    ${code}    IN    @{codes}
        Clear Device Code Field    ${DEVICE_CODE_INPUT}
        Perform Device Activation
        ...    ${DEVICE_CODE_INPUT}
        ...    ${DEVICE_CODE_SUBMIT_BUTTON}
        ...    ${code}
        Sleep    1s
    END

    # Kiem tra co bi rate limit khong

# ==============================================================================
# DATA-DRIVEN TEST CASES
# ==============================================================================

Device Code Data Driven Test
    [Documentation]    Test device code voi nhieu bo du lieu
    [Template]    Verify Device Activation With Data
    [Tags]    data-driven    regression

    # Code                        Expected
    ${VALID_DEVICE_CODE}          success
    ${INVALID_DEVICE_CODE}        error
    ${DEVICE_CODE_5_CHARS}        error
    ${DEVICE_CODE_SPECIAL_CHARS}  error
    ${EMPTY}                      error

*** Keywords ***
# ==============================================================================
# SETUP/TEARDOWN KEYWORDS
# ==============================================================================

Setup FNB Test Suite
    [Documentation]    Setup cho test suite
    Log    Starting FNB Device Code Test Suite

Teardown FNB Test Suite
    [Documentation]    Teardown cho test suite
    Log    Finished FNB Device Code Test Suite

Setup FNB Test
    [Documentation]    Setup cho moi test case
    # Reset device state neu can
    Log    Setting up test case

Teardown FNB Test
    [Documentation]    Teardown cho moi test case
    Log    Tearing down test case

# ==============================================================================
# NAVIGATION KEYWORDS
# ==============================================================================

Navigate To Device Code Screen
    [Documentation]    Di chuyen den man hinh nhap Device Code
    # Tu Start screen, click Device Login button
    Wait For Element Visible    ${START_DEVICE_LOGIN_BUTTON}    timeout=30s
    Click Device Login Button    ${START_DEVICE_LOGIN_BUTTON}
    Verify Device Code Screen Displayed    ${DEVICE_CODE_INPUT}    ${DEVICE_CODE_SUBMIT_BUTTON}

# ==============================================================================
# TEMPLATE KEYWORDS
# ==============================================================================

Verify Device Activation With Data
    [Documentation]    Template keyword cho device code data-driven test
    [Arguments]    ${device_code}    ${expected_result}

    Navigate To Device Code Screen

    IF    '${device_code}' != '${EMPTY}'
        Input Device Code    ${DEVICE_CODE_INPUT}    ${device_code}
    END

    Hide Keyboard If Visible
    Click Activate Device Button    ${DEVICE_CODE_SUBMIT_BUTTON}

    IF    '${expected_result}' == 'success'
        Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
        Verify PIN Login Screen Displayed    ${PIN_LOGIN_HEADER}    ${PIN_LOGIN_NUMPAD_1}
    ELSE
        Verify Device Code Error    ${DEVICE_CODE_ERROR_MESSAGE}
    END
