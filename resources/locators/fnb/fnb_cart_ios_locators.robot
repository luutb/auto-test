*** Variables ***
# ==============================================================================
# FNB CART iOS LOCATORS
# ==============================================================================
# Locators cho man hinh Cart cua ung dung FNB React Native tren iOS
# Convention: ${SCREEN_ELEMENT_TYPE}
# ==============================================================================

# ------------------------------------------------------------------------------
# CART LIST SCREEN LOCATORS (Man hinh danh sach don hang)
# ------------------------------------------------------------------------------
${CART_LIST_CONTAINER}                    accessibility_id=cart_list_container
${CART_LIST_HEADER}                       accessibility_id=tv_cart_header
${CART_LIST_SEARCH_INPUT}                 accessibility_id=edt_search_cart
${CART_LIST_FLATLIST}                     accessibility_id=rv_cart_list
${CART_LIST_EMPTY_MESSAGE}                accessibility_id=tv_empty_cart
${CART_LIST_LOADING}                      accessibility_id=progress_cart_loading
${CART_LIST_REFRESH}                      accessibility_id=swipe_refresh_cart

# Cart filter tabs
${CART_FILTER_TAB_ALL}                    accessibility_id=tab_all
${CART_FILTER_TAB_DINE_IN}                accessibility_id=tab_dine_in
${CART_FILTER_TAB_TAKE_AWAY}              accessibility_id=tab_take_away
${CART_FILTER_TAB_SHIPPING}               accessibility_id=tab_shipping
${CART_FILTER_TAB_CHANNEL}                accessibility_id=tab_channel

# Cart filter badges
${CART_BADGE_ALL}                         accessibility_id=badge_all
${CART_BADGE_DINE_IN}                     accessibility_id=badge_dine_in
${CART_BADGE_TAKE_AWAY}                   accessibility_id=badge_take_away
${CART_BADGE_SHIPPING}                    accessibility_id=badge_shipping
${CART_BADGE_CHANNEL}                     accessibility_id=badge_channel

# Cart item in list
${CART_ITEM_CONTAINER}                    accessibility_id=item_cart
${CART_ITEM_STATUS_BADGE}                 accessibility_id=tv_cart_status
${CART_ITEM_DINE_TYPE_ICON}               accessibility_id=img_dine_type
${CART_ITEM_TOTAL_PRICE}                  accessibility_id=tv_cart_total
${CART_ITEM_CUSTOMER_NAME}                accessibility_id=tv_customer_name
${CART_ITEM_CREATED_TIME}                 accessibility_id=tv_created_time
${CART_ITEM_ITEM_COUNT}                   accessibility_id=tv_item_count

# XPath backup
${CART_ITEM_BY_INDEX}                     //XCUIElementTypeCell[%d]

# Create cart button
${CART_CREATE_BUTTON}                     accessibility_id=btn_create_cart
${CART_CREATE_FAB}                        accessibility_id=fab_create_cart

# ------------------------------------------------------------------------------
# CREATE/UPDATE CART SCREEN LOCATORS (Man hinh tao/sua don hang)
# ------------------------------------------------------------------------------
${CREATE_CART_CONTAINER}                  accessibility_id=create_cart_container
${CREATE_CART_HEADER}                     accessibility_id=tv_create_cart_header
${CREATE_CART_BACK_BUTTON}                accessibility_id=btn_cart_back

# Dine type selector
${CART_DINE_TYPE_SELECTOR}                accessibility_id=layout_dine_type
${CART_DINE_TYPE_DINE_IN}                 accessibility_id=btn_dine_in
${CART_DINE_TYPE_TAKE_AWAY}               accessibility_id=btn_take_away
${CART_DINE_TYPE_SHIPPING}                accessibility_id=btn_shipping

# Table selection (for dine-in)
${CART_TABLE_SELECTOR}                    accessibility_id=layout_table_selector
${CART_TABLE_SELECTED}                    accessibility_id=tv_selected_table
${CART_TABLE_CHANGE_BUTTON}               accessibility_id=btn_change_table

# Customer section
${CART_CUSTOMER_SECTION}                  accessibility_id=layout_customer
${CART_CUSTOMER_ADD_BUTTON}               accessibility_id=btn_add_customer
${CART_CUSTOMER_NAME}                     accessibility_id=tv_cart_customer_name
${CART_CUSTOMER_PHONE}                    accessibility_id=tv_cart_customer_phone
${CART_CUSTOMER_COUNT}                    accessibility_id=tv_customer_count
${CART_CUSTOMER_COUNT_INCREASE}           accessibility_id=btn_customer_increase
${CART_CUSTOMER_COUNT_DECREASE}           accessibility_id=btn_customer_decrease

# Items section
${CART_ITEMS_SECTION}                     accessibility_id=layout_cart_items
${CART_ITEMS_LIST}                        accessibility_id=rv_cart_items
${CART_ITEMS_EMPTY}                       accessibility_id=tv_no_items
${CART_ADD_ITEMS_BUTTON}                  accessibility_id=btn_add_items

# Cart item row
${CART_ITEM_ROW}                          accessibility_id=item_cart_row
${CART_ITEM_NAME}                         accessibility_id=tv_item_name
${CART_ITEM_PRICE}                        accessibility_id=tv_item_price
${CART_ITEM_QUANTITY}                     accessibility_id=tv_item_quantity
${CART_ITEM_QUANTITY_INCREASE}            accessibility_id=btn_item_increase
${CART_ITEM_QUANTITY_DECREASE}            accessibility_id=btn_item_decrease
${CART_ITEM_DELETE_BUTTON}                accessibility_id=btn_item_delete
${CART_ITEM_SUBTOTAL}                     accessibility_id=tv_item_subtotal
${CART_ITEM_DISCOUNT_LABEL}               accessibility_id=tv_item_discount
${CART_ITEM_MODIFIER_LABEL}               accessibility_id=tv_item_modifiers
${CART_ITEM_NOTE}                         accessibility_id=tv_item_note

# Dynamic cart item by index
${CART_ITEM_ROW_BY_INDEX}                 //XCUIElementTypeCell[%d]

# Swipe to delete
${CART_ITEM_SWIPE_DELETE}                 accessibility_id=swipe_delete_action

# Note section
${CART_NOTE_SECTION}                      accessibility_id=layout_cart_note
${CART_NOTE_INPUT}                        accessibility_id=edt_cart_note
${CART_NOTE_ADD_BUTTON}                   accessibility_id=btn_add_note

# Discount section
${CART_DISCOUNT_SECTION}                  accessibility_id=layout_cart_discount
${CART_DISCOUNT_ADD_BUTTON}               accessibility_id=btn_add_discount
${CART_DISCOUNT_LABEL}                    accessibility_id=tv_discount_label
${CART_DISCOUNT_VALUE}                    accessibility_id=tv_discount_value
${CART_DISCOUNT_REMOVE_BUTTON}            accessibility_id=btn_remove_discount

# Summary section
${CART_SUMMARY_SECTION}                   accessibility_id=layout_cart_summary
${CART_SUMMARY_SUBTOTAL_LABEL}            accessibility_id=tv_subtotal_label
${CART_SUMMARY_SUBTOTAL_VALUE}            accessibility_id=tv_subtotal_value
${CART_SUMMARY_DISCOUNT_LABEL}            accessibility_id=tv_summary_discount_label
${CART_SUMMARY_DISCOUNT_VALUE}            accessibility_id=tv_summary_discount_value
${CART_SUMMARY_TAX_LABEL}                 accessibility_id=tv_tax_label
${CART_SUMMARY_TAX_VALUE}                 accessibility_id=tv_tax_value
${CART_SUMMARY_SERVICE_FEE_LABEL}         accessibility_id=tv_service_fee_label
${CART_SUMMARY_SERVICE_FEE_VALUE}         accessibility_id=tv_service_fee_value
${CART_SUMMARY_TOTAL_LABEL}               accessibility_id=tv_total_label
${CART_SUMMARY_TOTAL_VALUE}               accessibility_id=tv_total_value

# Footer buttons
${CART_FOOTER_SECTION}                    accessibility_id=layout_cart_footer
${CART_SAVE_BUTTON}                       accessibility_id=btn_save_cart
${CART_CHECKOUT_BUTTON}                   accessibility_id=btn_checkout
${CART_PAY_BUTTON}                        accessibility_id=btn_pay
${CART_MORE_OPTIONS_BUTTON}               accessibility_id=btn_more_options

# ------------------------------------------------------------------------------
# DETAIL CART ITEM SCREEN LOCATORS (Chi tiet san pham trong gio hang)
# ------------------------------------------------------------------------------
${DETAIL_ITEM_CONTAINER}                  accessibility_id=detail_item_container
${DETAIL_ITEM_HEADER}                     accessibility_id=tv_detail_item_header
${DETAIL_ITEM_BACK_BUTTON}                accessibility_id=btn_detail_back
${DETAIL_ITEM_IMAGE}                      accessibility_id=img_item_detail
${DETAIL_ITEM_NAME}                       accessibility_id=tv_detail_item_name
${DETAIL_ITEM_PRICE}                      accessibility_id=tv_detail_item_price
${DETAIL_ITEM_QUANTITY}                   accessibility_id=tv_detail_quantity
${DETAIL_ITEM_QUANTITY_INCREASE}          accessibility_id=btn_detail_increase
${DETAIL_ITEM_QUANTITY_DECREASE}          accessibility_id=btn_detail_decrease

# Modifiers section
${DETAIL_ITEM_MODIFIERS_SECTION}          accessibility_id=layout_modifiers
${DETAIL_ITEM_MODIFIER_GROUP}             accessibility_id=layout_modifier_group
${DETAIL_ITEM_MODIFIER_OPTION}            accessibility_id=item_modifier_option
${DETAIL_ITEM_MODIFIER_CHECKBOX}          accessibility_id=cb_modifier

# Item discount
${DETAIL_ITEM_DISCOUNT_SECTION}           accessibility_id=layout_item_discount
${DETAIL_ITEM_DISCOUNT_TYPE}              accessibility_id=spinner_discount_type
${DETAIL_ITEM_DISCOUNT_VALUE_INPUT}       accessibility_id=edt_discount_value
${DETAIL_ITEM_DISCOUNT_APPLY}             accessibility_id=btn_apply_discount

# Item note
${DETAIL_ITEM_NOTE_SECTION}               accessibility_id=layout_item_note
${DETAIL_ITEM_NOTE_INPUT}                 accessibility_id=edt_item_note

# Time-based pricing (for hourly items)
${DETAIL_ITEM_TIME_SECTION}               accessibility_id=layout_time_pricing
${DETAIL_ITEM_START_TIME}                 accessibility_id=tv_start_time
${DETAIL_ITEM_END_TIME}                   accessibility_id=tv_end_time
${DETAIL_ITEM_DURATION}                   accessibility_id=tv_duration
${DETAIL_ITEM_TIME_SUBTOTAL}              accessibility_id=tv_time_subtotal

# Footer
${DETAIL_ITEM_SUBTOTAL}                   accessibility_id=tv_detail_subtotal
${DETAIL_ITEM_CONFIRM_BUTTON}             accessibility_id=btn_confirm_item
${DETAIL_ITEM_REMOVE_BUTTON}              accessibility_id=btn_remove_item

# ------------------------------------------------------------------------------
# SELECT ITEMS SCREEN LOCATORS (Chon san pham)
# ------------------------------------------------------------------------------
${SELECT_ITEMS_CONTAINER}                 accessibility_id=select_items_container
${SELECT_ITEMS_HEADER}                    accessibility_id=tv_select_items_header
${SELECT_ITEMS_BACK_BUTTON}               accessibility_id=btn_select_back
${SELECT_ITEMS_SEARCH_INPUT}              accessibility_id=edt_search_items
${SELECT_ITEMS_CATEGORY_LIST}             accessibility_id=rv_categories
${SELECT_ITEMS_PRODUCTS_LIST}             accessibility_id=rv_products
${SELECT_ITEMS_CART_BADGE}                accessibility_id=badge_cart_count
${SELECT_ITEMS_VIEW_CART_BUTTON}          accessibility_id=btn_view_cart

# Product item
${SELECT_PRODUCT_ITEM}                    accessibility_id=item_product
${SELECT_PRODUCT_IMAGE}                   accessibility_id=img_product
${SELECT_PRODUCT_NAME}                    accessibility_id=tv_product_name
${SELECT_PRODUCT_PRICE}                   accessibility_id=tv_product_price
${SELECT_PRODUCT_ADD_BUTTON}              accessibility_id=btn_add_product

# ------------------------------------------------------------------------------
# DISCOUNT SELECTION SCREEN LOCATORS
# ------------------------------------------------------------------------------
${DISCOUNT_DIALOG_CONTAINER}              accessibility_id=dialog_discount
${DISCOUNT_DIALOG_HEADER}                 accessibility_id=tv_discount_header
${DISCOUNT_LIST}                          accessibility_id=rv_discounts
${DISCOUNT_ITEM}                          accessibility_id=item_discount
${DISCOUNT_ITEM_NAME}                     accessibility_id=tv_discount_name
${DISCOUNT_ITEM_VALUE}                    accessibility_id=tv_discount_percent
${DISCOUNT_MANUAL_INPUT}                  accessibility_id=edt_manual_discount
${DISCOUNT_TYPE_PERCENTAGE}               accessibility_id=rb_percentage
${DISCOUNT_TYPE_FIXED}                    accessibility_id=rb_fixed
${DISCOUNT_APPLY_BUTTON}                  accessibility_id=btn_apply_discount
${DISCOUNT_CANCEL_BUTTON}                 accessibility_id=btn_cancel_discount

# ------------------------------------------------------------------------------
# TABLE SELECTION SCREEN LOCATORS (Chon ban)
# ------------------------------------------------------------------------------
${TABLE_DIALOG_CONTAINER}                 accessibility_id=dialog_table
${TABLE_DIALOG_HEADER}                    accessibility_id=tv_table_header
${TABLE_AREA_LIST}                        accessibility_id=rv_areas
${TABLE_LIST}                             accessibility_id=rv_tables
${TABLE_ITEM}                             accessibility_id=item_table
${TABLE_ITEM_NUMBER}                      accessibility_id=tv_table_number
${TABLE_ITEM_STATUS}                      accessibility_id=tv_table_status
${TABLE_CONFIRM_BUTTON}                   accessibility_id=btn_confirm_table
${TABLE_CANCEL_BUTTON}                    accessibility_id=btn_cancel_table

# ------------------------------------------------------------------------------
# CUSTOMER SELECTION SCREEN LOCATORS
# ------------------------------------------------------------------------------
${CUSTOMER_DIALOG_CONTAINER}              accessibility_id=dialog_customer
${CUSTOMER_DIALOG_HEADER}                 accessibility_id=tv_customer_header
${CUSTOMER_SEARCH_INPUT}                  accessibility_id=edt_search_customer
${CUSTOMER_LIST}                          accessibility_id=rv_customers
${CUSTOMER_ITEM}                          accessibility_id=item_customer
${CUSTOMER_ITEM_NAME}                     accessibility_id=tv_cust_name
${CUSTOMER_ITEM_PHONE}                    accessibility_id=tv_cust_phone
${CUSTOMER_ADD_NEW_BUTTON}                accessibility_id=btn_add_new_customer
${CUSTOMER_CONFIRM_BUTTON}                accessibility_id=btn_confirm_customer
${CUSTOMER_CANCEL_BUTTON}                 accessibility_id=btn_cancel_customer

# ------------------------------------------------------------------------------
# SHIPPING ADDRESS SCREEN LOCATORS
# ------------------------------------------------------------------------------
${SHIPPING_SECTION}                       accessibility_id=layout_shipping
${SHIPPING_ADDRESS_INPUT}                 accessibility_id=edt_shipping_address
${SHIPPING_PHONE_INPUT}                   accessibility_id=edt_shipping_phone
${SHIPPING_NAME_INPUT}                    accessibility_id=edt_shipping_name
${SHIPPING_CARRIER_SELECTOR}              accessibility_id=spinner_carrier
${SHIPPING_FEE_INPUT}                     accessibility_id=edt_shipping_fee

# ------------------------------------------------------------------------------
# CONFIRMATION DIALOGS
# ------------------------------------------------------------------------------
${CART_CONFIRM_DELETE_DIALOG}             //XCUIElementTypeAlert
${CART_CONFIRM_DELETE_MESSAGE}            //XCUIElementTypeAlert//XCUIElementTypeStaticText[2]
${CART_CONFIRM_DELETE_YES}                //XCUIElementTypeAlert//XCUIElementTypeButton[@name="OK" or @name="Yes" or @name="Xoa"]
${CART_CONFIRM_DELETE_NO}                 //XCUIElementTypeAlert//XCUIElementTypeButton[@name="Cancel" or @name="No" or @name="Huy"]

${CART_UNSAVED_CHANGES_DIALOG}            //XCUIElementTypeAlert
${CART_UNSAVED_SAVE_BUTTON}               //XCUIElementTypeAlert//XCUIElementTypeButton[@name="Save" or @name="Luu"]
${CART_UNSAVED_DISCARD_BUTTON}            //XCUIElementTypeAlert//XCUIElementTypeButton[@name="Discard" or @name="Bo qua"]

# ------------------------------------------------------------------------------
# SUCCESS/ERROR MESSAGES
# ------------------------------------------------------------------------------
${CART_SUCCESS_TOAST}                     accessibility_id=toast_message
${CART_ERROR_MESSAGE}                     accessibility_id=tv_cart_error
${CART_VALIDATION_ERROR}                  accessibility_id=tv_validation_error

# ------------------------------------------------------------------------------
# iOS SPECIFIC - Keyboard handling
# ------------------------------------------------------------------------------
${IOS_KEYBOARD}                           //XCUIElementTypeKeyboard
${IOS_KEYBOARD_DONE}                      //XCUIElementTypeButton[@name="Done"]
${IOS_KEYBOARD_RETURN}                    //XCUIElementTypeButton[@name="Return"]

# ------------------------------------------------------------------------------
# iOS SPECIFIC - Predicate strings
# ------------------------------------------------------------------------------
${CART_ITEM_PREDICATE}                    type == 'XCUIElementTypeCell' AND name CONTAINS 'cart'
${PRODUCT_ITEM_PREDICATE}                 type == 'XCUIElementTypeCell' AND name CONTAINS 'product'

# ------------------------------------------------------------------------------
# iOS SPECIFIC - Class chains
# ------------------------------------------------------------------------------
${CART_FIRST_ITEM_CHAIN}                  **/XCUIElementTypeCell[1]
${CART_ITEMS_CHAIN}                       **/XCUIElementTypeCell[`name CONTAINS 'item_cart'`]
