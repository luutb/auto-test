*** Variables ***
# ==============================================================================
# FNB iOS LOCATORS
# ==============================================================================
# Locators cho ung dung FNB React Native tren iOS
# Convention: ${SCREEN_ELEMENT_TYPE}
# ==============================================================================

# ------------------------------------------------------------------------------
# START SCREEN LOCATORS (Man hinh khoi dong)
# ------------------------------------------------------------------------------
${START_LOGO}                         accessibility_id=img_logo
${START_SSO_LOGIN_BUTTON}             accessibility_id=btn_sso_login
${START_DEVICE_LOGIN_BUTTON}          accessibility_id=btn_device_login
${START_PHONE_LOGIN_LINK}             accessibility_id=tv_phone_login

# XPath backup
${START_SSO_LOGIN_BUTTON_XPATH}       //XCUIElementTypeButton[@name="btn_sso_login"]
${START_DEVICE_LOGIN_BUTTON_XPATH}    //XCUIElementTypeButton[@name="btn_device_login"]

# ------------------------------------------------------------------------------
# PHONE LOGIN SCREEN LOCATORS (Dang nhap bang SĐT)
# ------------------------------------------------------------------------------
${PHONE_LOGIN_HEADER}                 accessibility_id=tv_login_header
${PHONE_LOGIN_PHONE_INPUT}            accessibility_id=edt_phone
${PHONE_LOGIN_PASSWORD_INPUT}         accessibility_id=edt_password
${PHONE_LOGIN_SHOW_PASSWORD_BUTTON}   accessibility_id=btn_show_password
${PHONE_LOGIN_SUBMIT_BUTTON}          accessibility_id=btn_login
${PHONE_LOGIN_PIN_LOGIN_LINK}         accessibility_id=tv_pin_login
${PHONE_LOGIN_BACK_BUTTON}            accessibility_id=btn_back
${PHONE_LOGIN_ERROR_MESSAGE}          accessibility_id=tv_error_message

# XPath backup
${PHONE_LOGIN_PHONE_INPUT_XPATH}      //XCUIElementTypeTextField[@name="edt_phone"]
${PHONE_LOGIN_PASSWORD_INPUT_XPATH}   //XCUIElementTypeSecureTextField[@name="edt_password"]
${PHONE_LOGIN_SUBMIT_BUTTON_XPATH}    //XCUIElementTypeButton[@name="btn_login"]

# Predicate string (iOS specific)
${PHONE_LOGIN_PHONE_INPUT_PRED}       type == 'XCUIElementTypeTextField' AND name CONTAINS 'phone'
${PHONE_LOGIN_PASSWORD_INPUT_PRED}    type == 'XCUIElementTypeSecureTextField' AND name CONTAINS 'password'

# ------------------------------------------------------------------------------
# OTP LOGIN SCREEN LOCATORS (Dang nhap bang OTP)
# ------------------------------------------------------------------------------
${OTP_LOGIN_HEADER}                   accessibility_id=tv_otp_header
${OTP_LOGIN_PHONE_INPUT}              accessibility_id=edt_otp_phone
${OTP_LOGIN_SEND_OTP_BUTTON}          accessibility_id=btn_send_otp
${OTP_LOGIN_OTP_INPUT}                accessibility_id=edt_otp_code
${OTP_LOGIN_VERIFY_BUTTON}            accessibility_id=btn_verify_otp
${OTP_LOGIN_RESEND_BUTTON}            accessibility_id=btn_resend_otp
${OTP_LOGIN_COUNTDOWN_TIMER}          accessibility_id=tv_countdown
${OTP_LOGIN_ERROR_MESSAGE}            accessibility_id=tv_otp_error
${OTP_LOGIN_BACK_BUTTON}              accessibility_id=btn_otp_back

# XPath backup
${OTP_LOGIN_OTP_INPUT_XPATH}          //XCUIElementTypeTextField[@name="edt_otp_code"]

# ------------------------------------------------------------------------------
# PIN LOGIN SCREEN LOCATORS (Dang nhap bang PIN - Nhan vien)
# ------------------------------------------------------------------------------
${PIN_LOGIN_HEADER}                   accessibility_id=tv_pin_header
${PIN_LOGIN_DEVICE_INFO}              accessibility_id=tv_device_info
${PIN_LOGIN_PIN_INPUT}                accessibility_id=edt_pin
${PIN_LOGIN_NUMPAD_0}                 accessibility_id=btn_num_0
${PIN_LOGIN_NUMPAD_1}                 accessibility_id=btn_num_1
${PIN_LOGIN_NUMPAD_2}                 accessibility_id=btn_num_2
${PIN_LOGIN_NUMPAD_3}                 accessibility_id=btn_num_3
${PIN_LOGIN_NUMPAD_4}                 accessibility_id=btn_num_4
${PIN_LOGIN_NUMPAD_5}                 accessibility_id=btn_num_5
${PIN_LOGIN_NUMPAD_6}                 accessibility_id=btn_num_6
${PIN_LOGIN_NUMPAD_7}                 accessibility_id=btn_num_7
${PIN_LOGIN_NUMPAD_8}                 accessibility_id=btn_num_8
${PIN_LOGIN_NUMPAD_9}                 accessibility_id=btn_num_9
${PIN_LOGIN_NUMPAD_DELETE}            accessibility_id=btn_num_delete
${PIN_LOGIN_SUBMIT_BUTTON}            accessibility_id=btn_pin_login
${PIN_LOGIN_SWITCH_USER_LINK}         accessibility_id=tv_switch_user
${PIN_LOGIN_ERROR_MESSAGE}            accessibility_id=tv_pin_error

# PIN dots
${PIN_LOGIN_DOT_1}                    accessibility_id=pin_dot_1
${PIN_LOGIN_DOT_2}                    accessibility_id=pin_dot_2
${PIN_LOGIN_DOT_3}                    accessibility_id=pin_dot_3
${PIN_LOGIN_DOT_4}                    accessibility_id=pin_dot_4
${PIN_LOGIN_DOT_5}                    accessibility_id=pin_dot_5
${PIN_LOGIN_DOT_6}                    accessibility_id=pin_dot_6

# XPath for numpad
${PIN_LOGIN_NUMPAD_XPATH}             //XCUIElementTypeButton[@name="btn_num_%d"]

# ------------------------------------------------------------------------------
# DEVICE CODE SCREEN LOCATORS (Kich hoat thiet bi)
# ------------------------------------------------------------------------------
${DEVICE_CODE_HEADER}                 accessibility_id=tv_device_header
${DEVICE_CODE_INSTRUCTION}            accessibility_id=tv_device_instruction
${DEVICE_CODE_INPUT}                  accessibility_id=edt_device_code
${DEVICE_CODE_SUBMIT_BUTTON}          accessibility_id=btn_activate_device
${DEVICE_CODE_ERROR_MESSAGE}          accessibility_id=tv_device_error
${DEVICE_CODE_BACK_BUTTON}            accessibility_id=btn_device_back

# XPath backup
${DEVICE_CODE_INPUT_XPATH}            //XCUIElementTypeTextField[@name="edt_device_code"]

# ------------------------------------------------------------------------------
# SELECT STORE SCREEN LOCATORS (Chon cua hang)
# ------------------------------------------------------------------------------
${SELECT_STORE_HEADER}                accessibility_id=tv_store_header
${SELECT_STORE_SEARCH_INPUT}          accessibility_id=edt_search_store
${SELECT_STORE_LIST}                  accessibility_id=rv_store_list
${SELECT_STORE_ITEM}                  accessibility_id=item_store
${SELECT_STORE_ITEM_NAME}             accessibility_id=tv_store_name
${SELECT_STORE_ITEM_ADDRESS}          accessibility_id=tv_store_address
${SELECT_STORE_ITEM_STATUS}           accessibility_id=tv_store_status
${SELECT_STORE_CONFIRM_BUTTON}        accessibility_id=btn_confirm_store
${SELECT_STORE_EMPTY_MESSAGE}         accessibility_id=tv_no_stores

# Dynamic store item
${SELECT_STORE_ITEM_BY_INDEX}         //XCUIElementTypeCell[%d]

# ------------------------------------------------------------------------------
# SSO LOGIN LOCATORS (Dang nhap SSO)
# ------------------------------------------------------------------------------
${SSO_WEBVIEW}                        //XCUIElementTypeWebView
${SSO_EMAIL_INPUT}                    //XCUIElementTypeTextField[@name="email"]
${SSO_PASSWORD_INPUT}                 //XCUIElementTypeSecureTextField[@name="password"]
${SSO_LOGIN_BUTTON}                   //XCUIElementTypeButton[@name="Đăng nhập"]
${SSO_CANCEL_BUTTON}                  accessibility_id=btn_sso_cancel

# ------------------------------------------------------------------------------
# COMMON ELEMENTS
# ------------------------------------------------------------------------------
${FNB_LOADING_INDICATOR}              accessibility_id=progress_loading
${FNB_ALERT_DIALOG}                   //XCUIElementTypeAlert
${FNB_ALERT_TITLE}                    //XCUIElementTypeAlert//XCUIElementTypeStaticText[1]
${FNB_ALERT_MESSAGE}                  //XCUIElementTypeAlert//XCUIElementTypeStaticText[2]
${FNB_ALERT_OK_BUTTON}                //XCUIElementTypeAlert//XCUIElementTypeButton[@name="OK"]
${FNB_ALERT_CANCEL_BUTTON}            //XCUIElementTypeAlert//XCUIElementTypeButton[@name="Cancel"]

# Keyboard
${IOS_KEYBOARD}                       //XCUIElementTypeKeyboard
${IOS_KEYBOARD_DONE}                  //XCUIElementTypeButton[@name="Done"]
${IOS_KEYBOARD_RETURN}                //XCUIElementTypeButton[@name="Return"]

# ------------------------------------------------------------------------------
# HOME SCREEN LOCATORS (Verify login success)
# ------------------------------------------------------------------------------
${HOME_SCREEN_CONTAINER}              accessibility_id=home_container
${HOME_BOTTOM_NAV}                    accessibility_id=bottom_navigation
${HOME_USER_AVATAR}                   accessibility_id=img_avatar
${HOME_STORE_NAME}                    accessibility_id=tv_store_name
${HOME_MENU_BUTTON}                   accessibility_id=btn_menu
