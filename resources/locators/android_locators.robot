*** Variables ***
# ==============================================================================
# ANDROID LOCATORS
# ==============================================================================
# Naming Convention: ${PAGE_ELEMENT_TYPE}
# Example: ${LOGIN_EMAIL_INPUT}, ${HOME_MENU_BUTTON}

# ------------------------------------------------------------------------------
# LOGIN PAGE LOCATORS
# ------------------------------------------------------------------------------
${LOGIN_EMAIL_INPUT}              id=com.sapo.dev:id/edt_email
${LOGIN_PASSWORD_INPUT}           id=com.sapo.dev:id/edt_password
${LOGIN_BUTTON}                   id=com.sapo.dev:id/btn_login
${LOGIN_FORGOT_PASSWORD_LINK}     id=com.sapo.dev:id/tv_forgot_password
${LOGIN_REGISTER_LINK}            id=com.sapo.dev:id/tv_register
${LOGIN_LOGO}                     id=com.sapo.dev:id/img_logo
${LOGIN_ERROR_MESSAGE}            id=com.sapo.dev:id/tv_error_message
${LOGIN_REMEMBER_CHECKBOX}        id=com.sapo.dev:id/cb_remember

# ------------------------------------------------------------------------------
# HOME PAGE LOCATORS
# ------------------------------------------------------------------------------
${HOME_MENU_BUTTON}               id=com.sapo.dev:id/btn_menu
${HOME_SEARCH_BAR}                id=com.sapo.dev:id/edt_search
${HOME_NOTIFICATION_ICON}         id=com.sapo.dev:id/btn_notification
${HOME_PROFILE_ICON}              id=com.sapo.dev:id/btn_profile
${HOME_BANNER_IMAGE}              id=com.sapo.dev:id/img_banner
${HOME_CATEGORY_LIST}             id=com.sapo.dev:id/rv_categories
${HOME_PRODUCT_LIST}              id=com.sapo.dev:id/rv_products

# ------------------------------------------------------------------------------
# PRODUCT PAGE LOCATORS
# ------------------------------------------------------------------------------
${PRODUCT_IMAGE}                  id=com.sapo.dev:id/img_product
${PRODUCT_NAME}                   id=com.sapo.dev:id/tv_product_name
${PRODUCT_PRICE}                  id=com.sapo.dev:id/tv_price
${PRODUCT_DESCRIPTION}            id=com.sapo.dev:id/tv_description
${PRODUCT_ADD_TO_CART_BUTTON}     id=com.sapo.dev:id/btn_add_to_cart
${PRODUCT_BUY_NOW_BUTTON}         id=com.sapo.dev:id/btn_buy_now
${PRODUCT_QUANTITY_INPUT}         id=com.sapo.dev:id/edt_quantity
${PRODUCT_INCREASE_QTY_BUTTON}    id=com.sapo.dev:id/btn_increase
${PRODUCT_DECREASE_QTY_BUTTON}    id=com.sapo.dev:id/btn_decrease

# ------------------------------------------------------------------------------
# CART PAGE LOCATORS
# ------------------------------------------------------------------------------
${CART_ITEM_LIST}                 id=com.sapo.dev:id/rv_cart_items
${CART_TOTAL_AMOUNT}              id=com.sapo.dev:id/tv_total
${CART_CHECKOUT_BUTTON}           id=com.sapo.dev:id/btn_checkout
${CART_REMOVE_ITEM_BUTTON}        id=com.sapo.dev:id/btn_remove
${CART_EMPTY_MESSAGE}             id=com.sapo.dev:id/tv_empty_cart

# ------------------------------------------------------------------------------
# PROFILE PAGE LOCATORS
# ------------------------------------------------------------------------------
${PROFILE_AVATAR}                 id=com.sapo.dev:id/img_avatar
${PROFILE_USERNAME}               id=com.sapo.dev:id/tv_username
${PROFILE_EMAIL}                  id=com.sapo.dev:id/tv_email
${PROFILE_EDIT_BUTTON}            id=com.sapo.dev:id/btn_edit
${PROFILE_LOGOUT_BUTTON}          id=com.sapo.dev:id/btn_logout
${PROFILE_SETTINGS_BUTTON}        id=com.sapo.dev:id/btn_settings

# ------------------------------------------------------------------------------
# COMMON/SHARED LOCATORS
# ------------------------------------------------------------------------------
${COMMON_LOADING_INDICATOR}       id=com.sapo.dev:id/progress_bar
${COMMON_BACK_BUTTON}             id=com.sapo.dev:id/btn_back
${COMMON_CLOSE_BUTTON}            id=com.sapo.dev:id/btn_close
${COMMON_CONFIRM_DIALOG}          id=com.sapo.dev:id/dialog_confirm
${COMMON_CONFIRM_YES_BUTTON}      id=com.sapo.dev:id/btn_yes
${COMMON_CONFIRM_NO_BUTTON}       id=com.sapo.dev:id/btn_no
${COMMON_TOAST_MESSAGE}           //android.widget.Toast

# ------------------------------------------------------------------------------
# NAVIGATION BAR LOCATORS
# ------------------------------------------------------------------------------
${NAV_HOME_TAB}                   id=com.sapo.dev:id/nav_home
${NAV_SEARCH_TAB}                 id=com.sapo.dev:id/nav_search
${NAV_CART_TAB}                   id=com.sapo.dev:id/nav_cart
${NAV_NOTIFICATION_TAB}           id=com.sapo.dev:id/nav_notification
${NAV_PROFILE_TAB}                id=com.sapo.dev:id/nav_profile
