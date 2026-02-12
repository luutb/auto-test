*** Variables ***
# ==============================================================================
# FNB ANDROID LOCATORS
# ==============================================================================
# Locators cho ung dung FNB React Native tren Android
# Convention: ${SCREEN_ELEMENT_TYPE}
# ==============================================================================

# ------------------------------------------------------------------------------
# START SCREEN LOCATORS (Man hinh khoi dong)
# ------------------------------------------------------------------------------
${START_LOGO}                         id=sapobase:id/img_logo
${START_SSO_LOGIN_BUTTON}             id=sapobase:id/btn_sso_login
${START_DEVICE_LOGIN_BUTTON}          id=sapobase:id/btn_device_login
${START_PHONE_LOGIN_LINK}             id=sapobase:id/tv_phone_login

# React Native accessibility (backup locators)
${START_SSO_LOGIN_BUTTON_ACC}         //android.widget.Button[@content-desc="btn_sso_login"]
${START_DEVICE_LOGIN_BUTTON_ACC}      //android.widget.Button[@content-desc="btn_device_login"]
${START_PHONE_LOGIN_LINK_ACC}         //android.widget.TextView[@content-desc="tv_phone_login"]

# ------------------------------------------------------------------------------
# PHONE LOGIN SCREEN LOCATORS (Dang nhap bang SĐT)
# ------------------------------------------------------------------------------
${PHONE_LOGIN_HEADER}                 id=sapobase:id/tv_login_header
${PHONE_LOGIN_PHONE_INPUT}            id=sapobase:id/edt_phone
${PHONE_LOGIN_PASSWORD_INPUT}         id=sapobase:id/edt_password
${PHONE_LOGIN_SHOW_PASSWORD_BUTTON}   id=sapobase:id/btn_show_password
${PHONE_LOGIN_SUBMIT_BUTTON}          id=sapobase:id/btn_login
${PHONE_LOGIN_PIN_LOGIN_LINK}         id=sapobase:id/tv_pin_login
${PHONE_LOGIN_BACK_BUTTON}            id=sapobase:id/btn_back
${PHONE_LOGIN_ERROR_MESSAGE}          id=sapobase:id/tv_error_message

# React Native accessibility (backup locators)
${PHONE_LOGIN_PHONE_INPUT_ACC}        //android.widget.EditText[@content-desc="edt_phone"]
${PHONE_LOGIN_PASSWORD_INPUT_ACC}     //android.widget.EditText[@content-desc="edt_password"]
${PHONE_LOGIN_SUBMIT_BUTTON_ACC}      //android.widget.Button[@content-desc="btn_login"]

# XPath locators
${PHONE_LOGIN_PHONE_INPUT_XPATH}      //android.widget.EditText[contains(@text,'Số điện thoại') or contains(@hint,'phone')]
${PHONE_LOGIN_PASSWORD_INPUT_XPATH}   //android.widget.EditText[contains(@text,'Mật khẩu') or contains(@hint,'password')]

# ------------------------------------------------------------------------------
# OTP LOGIN SCREEN LOCATORS (Dang nhap bang OTP)
# ------------------------------------------------------------------------------
${OTP_LOGIN_HEADER}                   id=sapobase:id/tv_otp_header
${OTP_LOGIN_PHONE_INPUT}              id=sapobase:id/edt_otp_phone
${OTP_LOGIN_SEND_OTP_BUTTON}          id=sapobase:id/btn_send_otp
${OTP_LOGIN_OTP_INPUT}                id=sapobase:id/edt_otp_code
${OTP_LOGIN_VERIFY_BUTTON}            id=sapobase:id/btn_verify_otp
${OTP_LOGIN_RESEND_BUTTON}            id=sapobase:id/btn_resend_otp
${OTP_LOGIN_COUNTDOWN_TIMER}          id=sapobase:id/tv_countdown
${OTP_LOGIN_ERROR_MESSAGE}            id=sapobase:id/tv_otp_error
${OTP_LOGIN_BACK_BUTTON}              id=sapobase:id/btn_otp_back

# React Native accessibility
${OTP_LOGIN_PHONE_INPUT_ACC}          //android.widget.EditText[@content-desc="edt_otp_phone"]
${OTP_LOGIN_OTP_INPUT_ACC}            //android.widget.EditText[@content-desc="edt_otp_code"]

# ------------------------------------------------------------------------------
# PIN LOGIN SCREEN LOCATORS (Dang nhap bang PIN - Nhan vien)
# ------------------------------------------------------------------------------
${PIN_LOGIN_HEADER}                   id=sapobase:id/tv_pin_header
${PIN_LOGIN_DEVICE_INFO}              id=sapobase:id/tv_device_info
${PIN_LOGIN_PIN_INPUT}                id=sapobase:id/edt_pin
${PIN_LOGIN_NUMPAD_0}                 id=sapobase:id/btn_num_0
${PIN_LOGIN_NUMPAD_1}                 id=sapobase:id/btn_num_1
${PIN_LOGIN_NUMPAD_2}                 id=sapobase:id/btn_num_2
${PIN_LOGIN_NUMPAD_3}                 id=sapobase:id/btn_num_3
${PIN_LOGIN_NUMPAD_4}                 id=sapobase:id/btn_num_4
${PIN_LOGIN_NUMPAD_5}                 id=sapobase:id/btn_num_5
${PIN_LOGIN_NUMPAD_6}                 id=sapobase:id/btn_num_6
${PIN_LOGIN_NUMPAD_7}                 id=sapobase:id/btn_num_7
${PIN_LOGIN_NUMPAD_8}                 id=sapobase:id/btn_num_8
${PIN_LOGIN_NUMPAD_9}                 id=sapobase:id/btn_num_9
${PIN_LOGIN_NUMPAD_DELETE}            id=sapobase:id/btn_num_delete
${PIN_LOGIN_SUBMIT_BUTTON}            id=sapobase:id/btn_pin_login
${PIN_LOGIN_SWITCH_USER_LINK}         id=sapobase:id/tv_switch_user
${PIN_LOGIN_ERROR_MESSAGE}            id=sapobase:id/tv_pin_error

# PIN dots for visual feedback
${PIN_LOGIN_DOT_1}                    id=sapobase:id/pin_dot_1
${PIN_LOGIN_DOT_2}                    id=sapobase:id/pin_dot_2
${PIN_LOGIN_DOT_3}                    id=sapobase:id/pin_dot_3
${PIN_LOGIN_DOT_4}                    id=sapobase:id/pin_dot_4
${PIN_LOGIN_DOT_5}                    id=sapobase:id/pin_dot_5
${PIN_LOGIN_DOT_6}                    id=sapobase:id/pin_dot_6

# ------------------------------------------------------------------------------
# DEVICE CODE SCREEN LOCATORS (Kich hoat thiet bi)
# ------------------------------------------------------------------------------
${DEVICE_CODE_HEADER}                 id=sapobase:id/tv_device_header
${DEVICE_CODE_INSTRUCTION}            id=sapobase:id/tv_device_instruction
${DEVICE_CODE_INPUT}                  id=sapobase:id/edt_device_code
${DEVICE_CODE_SUBMIT_BUTTON}          id=sapobase:id/btn_activate_device
${DEVICE_CODE_ERROR_MESSAGE}          id=sapobase:id/tv_device_error
${DEVICE_CODE_BACK_BUTTON}            id=sapobase:id/btn_device_back

# React Native accessibility
${DEVICE_CODE_INPUT_ACC}              //android.widget.EditText[@content-desc="edt_device_code"]

# ------------------------------------------------------------------------------
# SELECT STORE SCREEN LOCATORS (Chon cua hang)
# ------------------------------------------------------------------------------
${SELECT_STORE_HEADER}                id=sapobase:id/tv_store_header
${SELECT_STORE_SEARCH_INPUT}          id=sapobase:id/edt_search_store
${SELECT_STORE_LIST}                  id=sapobase:id/rv_store_list
${SELECT_STORE_ITEM}                  id=sapobase:id/item_store
${SELECT_STORE_ITEM_NAME}             id=sapobase:id/tv_store_name
${SELECT_STORE_ITEM_ADDRESS}          id=sapobase:id/tv_store_address
${SELECT_STORE_ITEM_STATUS}           id=sapobase:id/tv_store_status
${SELECT_STORE_CONFIRM_BUTTON}        id=sapobase:id/btn_confirm_store
${SELECT_STORE_EMPTY_MESSAGE}         id=sapobase:id/tv_no_stores

# Dynamic store item by index
${SELECT_STORE_ITEM_BY_INDEX}         //android.widget.LinearLayout[@resource-id="sapobase:id/rv_store_list"]/android.widget.FrameLayout[%d]

# ------------------------------------------------------------------------------
# SSO LOGIN LOCATORS (Dang nhap SSO)
# ------------------------------------------------------------------------------
${SSO_WEBVIEW}                        //android.webkit.WebView
${SSO_EMAIL_INPUT}                    //android.widget.EditText[@resource-id="email"]
${SSO_PASSWORD_INPUT}                 //android.widget.EditText[@resource-id="password"]
${SSO_LOGIN_BUTTON}                   //android.widget.Button[@text="Đăng nhập"]
${SSO_CANCEL_BUTTON}                  id=sapobase:id/btn_sso_cancel

# ------------------------------------------------------------------------------
# COMMON ELEMENTS
# ------------------------------------------------------------------------------
${FNB_LOADING_INDICATOR}              id=sapobase:id/progress_loading
${FNB_TOAST_MESSAGE}                  //android.widget.Toast[1]
${FNB_ALERT_DIALOG}                   id=sapobase:id/dialog_alert
${FNB_ALERT_TITLE}                    id=sapobase:id/tv_alert_title
${FNB_ALERT_MESSAGE}                  id=sapobase:id/tv_alert_message
${FNB_ALERT_OK_BUTTON}                id=sapobase:id/btn_alert_ok
${FNB_ALERT_CANCEL_BUTTON}            id=sapobase:id/btn_alert_cancel

# ------------------------------------------------------------------------------
# HOME SCREEN LOCATORS (Verify login success)
# ------------------------------------------------------------------------------
${HOME_SCREEN_CONTAINER}              id=sapobase:id/home_container
${HOME_BOTTOM_NAV}                    id=sapobase:id/bottom_navigation
${HOME_USER_AVATAR}                   id=sapobase:id/img_avatar
${HOME_STORE_NAME}                    id=sapobase:id/tv_store_name
${HOME_MENU_BUTTON}                   id=sapobase:id/btn_menu
