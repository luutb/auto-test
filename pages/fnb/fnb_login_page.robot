*** Settings ***
Documentation     FNB Login Page - Keywords cho cac man hinh login
...               Bao gom: Phone Login, OTP Login, PIN Login, Device Code
Resource          ../common/base_page.robot

*** Keywords ***
# ==============================================================================
# START SCREEN KEYWORDS
# ==============================================================================

Verify Start Screen Displayed
    [Documentation]    Verify man hinh khoi dong hien thi
    [Arguments]    ${sso_button}    ${device_button}
    Wait For Element Visible    ${sso_button}    timeout=30s
    Wait For Element Visible    ${device_button}

Click SSO Login Button
    [Documentation]    Click nut dang nhap SSO
    [Arguments]    ${sso_button}
    Wait And Click Element    ${sso_button}

Click Device Login Button
    [Documentation]    Click nut dang nhap Device
    [Arguments]    ${device_button}
    Wait And Click Element    ${device_button}

Click Phone Login Link
    [Documentation]    Click link dang nhap bang so dien thoai
    [Arguments]    ${phone_link}
    Wait And Click Element    ${phone_link}

# ==============================================================================
# PHONE LOGIN KEYWORDS
# ==============================================================================

Verify Phone Login Screen Displayed
    [Documentation]    Verify man hinh dang nhap SĐT hien thi
    [Arguments]    ${phone_input}    ${password_input}    ${login_button}
    Wait For Element Visible    ${phone_input}    timeout=20s
    Wait For Element Visible    ${password_input}
    Wait For Element Visible    ${login_button}

Input Phone Number
    [Documentation]    Nhap so dien thoai
    [Arguments]    ${phone_input}    ${phone_number}
    Wait And Input Text    ${phone_input}    ${phone_number}

Input Login Password
    [Documentation]    Nhap mat khau
    [Arguments]    ${password_input}    ${password}
    Wait And Input Text    ${password_input}    ${password}

Click Show Password Button
    [Documentation]    Click nut hien mat khau
    [Arguments]    ${show_password_button}
    Wait And Click Element    ${show_password_button}

Click Phone Login Submit Button
    [Documentation]    Click nut dang nhap
    [Arguments]    ${login_button}
    Wait And Click Element    ${login_button}

Perform Phone Login
    [Documentation]    Thuc hien dang nhap bang SĐT va mat khau
    [Arguments]    ${phone_input}    ${password_input}    ${login_button}    ${phone_number}    ${password}
    Input Phone Number    ${phone_input}    ${phone_number}
    Input Login Password    ${password_input}    ${password}
    Hide Keyboard If Visible
    Click Phone Login Submit Button    ${login_button}

Verify Phone Login Error
    [Documentation]    Verify loi dang nhap hien thi
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}    timeout=10s
    IF    '${expected_message}' != '${EMPTY}'
        Verify Element Text    ${error_locator}    ${expected_message}
    END

Clear Phone Login Fields
    [Documentation]    Xoa du lieu trong cac truong
    [Arguments]    ${phone_input}    ${password_input}
    Clear Text    ${phone_input}
    Clear Text    ${password_input}

Navigate To PIN Login From Phone
    [Documentation]    Chuyen sang man hinh dang nhap PIN
    [Arguments]    ${pin_login_link}
    Wait And Click Element    ${pin_login_link}

# ==============================================================================
# OTP LOGIN KEYWORDS
# ==============================================================================

Verify OTP Login Screen Displayed
    [Documentation]    Verify man hinh dang nhap OTP hien thi
    [Arguments]    ${phone_input}    ${send_otp_button}
    Wait For Element Visible    ${phone_input}    timeout=20s
    Wait For Element Visible    ${send_otp_button}

Input OTP Phone Number
    [Documentation]    Nhap so dien thoai de nhan OTP
    [Arguments]    ${phone_input}    ${phone_number}
    Wait And Input Text    ${phone_input}    ${phone_number}

Click Send OTP Button
    [Documentation]    Click nut gui OTP
    [Arguments]    ${send_otp_button}
    Wait And Click Element    ${send_otp_button}

Wait For OTP Input Displayed
    [Documentation]    Cho truong nhap OTP hien thi sau khi gui
    [Arguments]    ${otp_input}
    Wait For Element Visible    ${otp_input}    timeout=30s

Input OTP Code
    [Documentation]    Nhap ma OTP
    [Arguments]    ${otp_input}    ${otp_code}
    Wait And Input Text    ${otp_input}    ${otp_code}

Click Verify OTP Button
    [Documentation]    Click nut xac nhan OTP
    [Arguments]    ${verify_button}
    Wait And Click Element    ${verify_button}

Click Resend OTP Button
    [Documentation]    Click nut gui lai OTP
    [Arguments]    ${resend_button}
    Wait And Click Element    ${resend_button}

Verify OTP Countdown Timer
    [Documentation]    Verify timer dem nguoc dang hien thi
    [Arguments]    ${countdown_locator}
    Wait For Element Visible    ${countdown_locator}

Perform Send OTP
    [Documentation]    Thuc hien gui OTP
    [Arguments]    ${phone_input}    ${send_otp_button}    ${phone_number}
    Input OTP Phone Number    ${phone_input}    ${phone_number}
    Hide Keyboard If Visible
    Click Send OTP Button    ${send_otp_button}

Perform Verify OTP
    [Documentation]    Thuc hien xac nhan OTP
    [Arguments]    ${otp_input}    ${verify_button}    ${otp_code}
    Input OTP Code    ${otp_input}    ${otp_code}
    Hide Keyboard If Visible
    Click Verify OTP Button    ${verify_button}

Perform Full OTP Login
    [Documentation]    Thuc hien day du quy trinh dang nhap OTP
    [Arguments]    ${phone_input}    ${send_button}    ${otp_input}    ${verify_button}    ${phone_number}    ${otp_code}
    Perform Send OTP    ${phone_input}    ${send_button}    ${phone_number}
    Wait For OTP Input Displayed    ${otp_input}
    Perform Verify OTP    ${otp_input}    ${verify_button}    ${otp_code}

Verify OTP Error
    [Documentation]    Verify loi OTP hien thi
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}    timeout=10s
    IF    '${expected_message}' != '${EMPTY}'
        Verify Element Text    ${error_locator}    ${expected_message}
    END

# ==============================================================================
# PIN LOGIN KEYWORDS
# ==============================================================================

Verify PIN Login Screen Displayed
    [Documentation]    Verify man hinh dang nhap PIN hien thi
    [Arguments]    ${pin_header}    ${numpad_1}
    Wait For Element Visible    ${pin_header}    timeout=20s
    Wait For Element Visible    ${numpad_1}

Input PIN Using Numpad
    [Documentation]    Nhap PIN su dung ban phim so
    [Arguments]    ${pin_code}    ${numpad_prefix}
    @{digits}=    Split String To Characters    ${pin_code}
    FOR    ${digit}    IN    @{digits}
        ${numpad_button}=    Set Variable    ${numpad_prefix}${digit}
        Wait And Click Element    ${numpad_button}
        Sleep    0.2s
    END

Click PIN Delete Button
    [Documentation]    Click nut xoa PIN
    [Arguments]    ${delete_button}
    Wait And Click Element    ${delete_button}

Clear PIN Input
    [Documentation]    Xoa toan bo PIN da nhap
    [Arguments]    ${delete_button}    ${pin_length}=6
    FOR    ${i}    IN RANGE    ${pin_length}
        Click PIN Delete Button    ${delete_button}
        Sleep    0.1s
    END

Click PIN Login Submit
    [Documentation]    Click nut dang nhap PIN
    [Arguments]    ${submit_button}
    Wait And Click Element    ${submit_button}

Perform PIN Login
    [Documentation]    Thuc hien dang nhap bang PIN
    [Arguments]    ${pin_code}    ${numpad_prefix}    ${submit_button}=${EMPTY}
    Input PIN Using Numpad    ${pin_code}    ${numpad_prefix}
    # Neu co nut submit rieng, click nut do
    IF    '${submit_button}' != '${EMPTY}'
        Click PIN Login Submit    ${submit_button}
    END

Verify PIN Error
    [Documentation]    Verify loi PIN hien thi
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}    timeout=10s
    IF    '${expected_message}' != '${EMPTY}'
        Verify Element Text    ${error_locator}    ${expected_message}
    END

Verify PIN Dots Filled
    [Documentation]    Verify so luong PIN dots da dien
    [Arguments]    ${dot_prefix}    ${expected_count}
    FOR    ${i}    IN RANGE    1    ${expected_count}+1
        ${dot_locator}=    Set Variable    ${dot_prefix}${i}
        Wait For Element Visible    ${dot_locator}
    END

Click Switch User Link
    [Documentation]    Click link chuyen nguoi dung
    [Arguments]    ${switch_user_link}
    Wait And Click Element    ${switch_user_link}

# ==============================================================================
# DEVICE CODE KEYWORDS
# ==============================================================================

Verify Device Code Screen Displayed
    [Documentation]    Verify man hinh nhap ma thiet bi hien thi
    [Arguments]    ${device_input}    ${submit_button}
    Wait For Element Visible    ${device_input}    timeout=20s
    Wait For Element Visible    ${submit_button}

Input Device Code
    [Documentation]    Nhap ma kich hoat thiet bi
    [Arguments]    ${device_input}    ${device_code}
    Wait And Input Text    ${device_input}    ${device_code}

Click Activate Device Button
    [Documentation]    Click nut kich hoat thiet bi
    [Arguments]    ${submit_button}
    Wait And Click Element    ${submit_button}

Perform Device Activation
    [Documentation]    Thuc hien kich hoat thiet bi
    [Arguments]    ${device_input}    ${submit_button}    ${device_code}
    Input Device Code    ${device_input}    ${device_code}
    Hide Keyboard If Visible
    Click Activate Device Button    ${submit_button}

Verify Device Code Error
    [Documentation]    Verify loi ma thiet bi hien thi
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}    timeout=10s
    IF    '${expected_message}' != '${EMPTY}'
        Verify Element Text    ${error_locator}    ${expected_message}
    END

Clear Device Code Field
    [Documentation]    Xoa ma thiet bi da nhap
    [Arguments]    ${device_input}
    Clear Text    ${device_input}

# ==============================================================================
# SELECT STORE KEYWORDS
# ==============================================================================

Verify Select Store Screen Displayed
    [Documentation]    Verify man hinh chon cua hang hien thi
    [Arguments]    ${store_header}    ${store_list}
    Wait For Element Visible    ${store_header}    timeout=20s
    Wait For Element Visible    ${store_list}

Search Store By Name
    [Documentation]    Tim kiem cua hang theo ten
    [Arguments]    ${search_input}    ${store_name}
    Wait And Input Text    ${search_input}    ${store_name}

Select Store By Index
    [Documentation]    Chon cua hang theo vi tri
    [Arguments]    ${store_item_template}    ${index}
    ${store_locator}=    Format String    ${store_item_template}    ${index}
    Wait And Click Element    ${store_locator}

Select First Store
    [Documentation]    Chon cua hang dau tien trong danh sach
    [Arguments]    ${store_item}
    Wait And Click Element    ${store_item}

Click Confirm Store Button
    [Documentation]    Click nut xac nhan cua hang
    [Arguments]    ${confirm_button}
    Wait And Click Element    ${confirm_button}

Verify No Stores Message
    [Documentation]    Verify thong bao khong co cua hang
    [Arguments]    ${empty_message_locator}
    Wait For Element Visible    ${empty_message_locator}

# ==============================================================================
# SSO LOGIN KEYWORDS
# ==============================================================================

Wait For SSO WebView
    [Documentation]    Cho WebView SSO load xong
    [Arguments]    ${webview_locator}
    Wait For Element Visible    ${webview_locator}    timeout=30s

Input SSO Email
    [Documentation]    Nhap email SSO
    [Arguments]    ${email_input}    ${email}
    Wait And Input Text    ${email_input}    ${email}

Input SSO Password
    [Documentation]    Nhap mat khau SSO
    [Arguments]    ${password_input}    ${password}
    Wait And Input Text    ${password_input}    ${password}

Click SSO Submit Button
    [Documentation]    Click nut dang nhap trong SSO WebView
    [Arguments]    ${login_button}
    Wait And Click Element    ${login_button}

Perform SSO Login
    [Documentation]    Thuc hien dang nhap SSO
    [Arguments]    ${email_input}    ${password_input}    ${login_button}    ${email}    ${password}
    Input SSO Email    ${email_input}    ${email}
    Input SSO Password    ${password_input}    ${password}
    Click SSO Submit Button    ${login_button}

Click SSO Cancel Button
    [Documentation]    Huy dang nhap SSO
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}

# ==============================================================================
# VERIFICATION KEYWORDS
# ==============================================================================

Verify Login Success
    [Documentation]    Verify dang nhap thanh cong - Home screen hien thi
    [Arguments]    ${home_container}
    Wait For Element Visible    ${home_container}    timeout=30s

Verify Login Success With Store Name
    [Documentation]    Verify dang nhap thanh cong va hien thi ten cua hang
    [Arguments]    ${home_container}    ${store_name_locator}    ${expected_store}=${EMPTY}
    Wait For Element Visible    ${home_container}    timeout=30s
    Wait For Element Visible    ${store_name_locator}
    IF    '${expected_store}' != '${EMPTY}'
        Verify Element Text    ${store_name_locator}    ${expected_store}
    END

Wait For FNB Loading Complete
    [Documentation]    Cho loading indicator bien mat
    [Arguments]    ${loading_locator}
    Wait Until Element Is Not Visible    ${loading_locator}    timeout=30s

Verify Toast Message
    [Documentation]    Verify toast message
    [Arguments]    ${toast_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${toast_locator}    timeout=5s
    IF    '${expected_message}' != '${EMPTY}'
        Verify Element Text    ${toast_locator}    ${expected_message}
    END

Verify Alert Dialog
    [Documentation]    Verify alert dialog hien thi
    [Arguments]    ${alert_locator}    ${title_locator}=${EMPTY}    ${expected_title}=${EMPTY}
    Wait For Element Visible    ${alert_locator}    timeout=10s
    IF    '${expected_title}' != '${EMPTY}'
        Verify Element Text    ${title_locator}    ${expected_title}
    END

Click Alert OK Button
    [Documentation]    Click nut OK tren alert
    [Arguments]    ${ok_button}
    Wait And Click Element    ${ok_button}

Click Alert Cancel Button
    [Documentation]    Click nut Cancel tren alert
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}
