*** Variables ***
# ==============================================================================
# iOS LOCATORS
# ==============================================================================
# Naming Convention: ${PAGE_ELEMENT_TYPE}
# Locator Types: accessibility_id, -ios predicate string, -ios class chain

# ------------------------------------------------------------------------------
# LOGIN PAGE LOCATORS
# ------------------------------------------------------------------------------
${LOGIN_EMAIL_INPUT}              accessibility_id=emailTextField
${LOGIN_PASSWORD_INPUT}           accessibility_id=passwordTextField
${LOGIN_BUTTON}                   accessibility_id=loginButton
${LOGIN_FORGOT_PASSWORD_LINK}     accessibility_id=forgotPasswordLink
${LOGIN_REGISTER_LINK}            accessibility_id=registerLink
${LOGIN_LOGO}                     accessibility_id=logoImage
${LOGIN_ERROR_MESSAGE}            accessibility_id=errorMessageLabel
${LOGIN_REMEMBER_CHECKBOX}        accessibility_id=rememberMeCheckbox

# iOS Predicate String alternatives
${LOGIN_BUTTON_PREDICATE}         -ios predicate string:label == "Login" AND type == "XCUIElementTypeButton"
${LOGIN_EMAIL_PREDICATE}          -ios predicate string:type == "XCUIElementTypeTextField" AND name CONTAINS "email"

# ------------------------------------------------------------------------------
# HOME PAGE LOCATORS
# ------------------------------------------------------------------------------
${HOME_MENU_BUTTON}               accessibility_id=menuButton
${HOME_SEARCH_BAR}                accessibility_id=searchBar
${HOME_NOTIFICATION_ICON}         accessibility_id=notificationButton
${HOME_PROFILE_ICON}              accessibility_id=profileButton
${HOME_BANNER_IMAGE}              accessibility_id=bannerImage
${HOME_CATEGORY_LIST}             accessibility_id=categoryCollectionView
${HOME_PRODUCT_LIST}              accessibility_id=productTableView

# iOS Class Chain alternatives
${HOME_FIRST_PRODUCT}             -ios class chain:**/XCUIElementTypeCell[1]
${HOME_SEARCH_FIELD}              -ios class chain:**/XCUIElementTypeSearchField

# ------------------------------------------------------------------------------
# PRODUCT PAGE LOCATORS
# ------------------------------------------------------------------------------
${PRODUCT_IMAGE}                  accessibility_id=productImage
${PRODUCT_NAME}                   accessibility_id=productNameLabel
${PRODUCT_PRICE}                  accessibility_id=productPriceLabel
${PRODUCT_DESCRIPTION}            accessibility_id=productDescriptionLabel
${PRODUCT_ADD_TO_CART_BUTTON}     accessibility_id=addToCartButton
${PRODUCT_BUY_NOW_BUTTON}         accessibility_id=buyNowButton
${PRODUCT_QUANTITY_INPUT}         accessibility_id=quantityTextField
${PRODUCT_INCREASE_QTY_BUTTON}    accessibility_id=increaseQuantityButton
${PRODUCT_DECREASE_QTY_BUTTON}    accessibility_id=decreaseQuantityButton

# ------------------------------------------------------------------------------
# CART PAGE LOCATORS
# ------------------------------------------------------------------------------
${CART_ITEM_LIST}                 accessibility_id=cartTableView
${CART_TOTAL_AMOUNT}              accessibility_id=totalAmountLabel
${CART_CHECKOUT_BUTTON}           accessibility_id=checkoutButton
${CART_REMOVE_ITEM_BUTTON}        accessibility_id=removeItemButton
${CART_EMPTY_MESSAGE}             accessibility_id=emptyCartLabel

# ------------------------------------------------------------------------------
# PROFILE PAGE LOCATORS
# ------------------------------------------------------------------------------
${PROFILE_AVATAR}                 accessibility_id=avatarImage
${PROFILE_USERNAME}               accessibility_id=usernameLabel
${PROFILE_EMAIL}                  accessibility_id=emailLabel
${PROFILE_EDIT_BUTTON}            accessibility_id=editProfileButton
${PROFILE_LOGOUT_BUTTON}          accessibility_id=logoutButton
${PROFILE_SETTINGS_BUTTON}        accessibility_id=settingsButton

# ------------------------------------------------------------------------------
# COMMON/SHARED LOCATORS
# ------------------------------------------------------------------------------
${COMMON_LOADING_INDICATOR}       accessibility_id=loadingIndicator
${COMMON_BACK_BUTTON}             accessibility_id=backButton
${COMMON_CLOSE_BUTTON}            accessibility_id=closeButton
${COMMON_CONFIRM_DIALOG}          accessibility_id=confirmDialog
${COMMON_CONFIRM_YES_BUTTON}      accessibility_id=yesButton
${COMMON_CONFIRM_NO_BUTTON}       accessibility_id=noButton
${COMMON_ALERT_DIALOG}            -ios class chain:**/XCUIElementTypeAlert

# iOS System Alert buttons
${IOS_ALERT_ALLOW}                accessibility_id=Allow
${IOS_ALERT_DONT_ALLOW}           accessibility_id=Don't Allow
${IOS_ALERT_OK}                   accessibility_id=OK
${IOS_ALERT_CANCEL}               accessibility_id=Cancel

# ------------------------------------------------------------------------------
# NAVIGATION BAR LOCATORS
# ------------------------------------------------------------------------------
${NAV_HOME_TAB}                   accessibility_id=homeTab
${NAV_SEARCH_TAB}                 accessibility_id=searchTab
${NAV_CART_TAB}                   accessibility_id=cartTab
${NAV_NOTIFICATION_TAB}           accessibility_id=notificationTab
${NAV_PROFILE_TAB}                accessibility_id=profileTab

# Tab Bar using Class Chain
${TAB_BAR}                        -ios class chain:**/XCUIElementTypeTabBar
${TAB_BAR_ITEM_HOME}              -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[1]
${TAB_BAR_ITEM_SEARCH}            -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[2]
${TAB_BAR_ITEM_CART}              -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[3]
${TAB_BAR_ITEM_PROFILE}           -ios class chain:**/XCUIElementTypeTabBar/XCUIElementTypeButton[4]

# ------------------------------------------------------------------------------
# KEYBOARD LOCATORS
# ------------------------------------------------------------------------------
${IOS_KEYBOARD_DONE}              accessibility_id=Done
${IOS_KEYBOARD_RETURN}            accessibility_id=Return
${IOS_KEYBOARD_NEXT}              accessibility_id=Next
${IOS_KEYBOARD_GO}                accessibility_id=Go
