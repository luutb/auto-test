*** Variables ***
# ==============================================================================
# FNB CART ANDROID LOCATORS
# ==============================================================================
# Locators cho man hinh Cart cua ung dung FNB React Native tren Android
# Convention: ${SCREEN_ELEMENT_TYPE}
# ==============================================================================

# ------------------------------------------------------------------------------
# CART LIST SCREEN LOCATORS (Man hinh danh sach don hang)
# ------------------------------------------------------------------------------
${CART_LIST_CONTAINER}                    id=sapobase:id/cart_list_container
${CART_LIST_HEADER}                       id=sapobase:id/tv_cart_header
${CART_LIST_SEARCH_INPUT}                 id=sapobase:id/edt_search_cart
${CART_LIST_FLATLIST}                     id=sapobase:id/rv_cart_list
${CART_LIST_EMPTY_MESSAGE}                id=sapobase:id/tv_empty_cart
${CART_LIST_LOADING}                      id=sapobase:id/progress_cart_loading
${CART_LIST_REFRESH}                      id=sapobase:id/swipe_refresh_cart

# Cart filter tabs
${CART_FILTER_TAB_ALL}                    id=sapobase:id/tab_all
${CART_FILTER_TAB_DINE_IN}                id=sapobase:id/tab_dine_in
${CART_FILTER_TAB_TAKE_AWAY}              id=sapobase:id/tab_take_away
${CART_FILTER_TAB_SHIPPING}               id=sapobase:id/tab_shipping
${CART_FILTER_TAB_CHANNEL}                id=sapobase:id/tab_channel

# Cart filter badges
${CART_BADGE_ALL}                         id=sapobase:id/badge_all
${CART_BADGE_DINE_IN}                     id=sapobase:id/badge_dine_in
${CART_BADGE_TAKE_AWAY}                   id=sapobase:id/badge_take_away
${CART_BADGE_SHIPPING}                    id=sapobase:id/badge_shipping
${CART_BADGE_CHANNEL}                     id=sapobase:id/badge_channel

# Cart item in list
${CART_ITEM_CONTAINER}                    id=sapobase:id/item_cart
${CART_ITEM_STATUS_BADGE}                 id=sapobase:id/tv_cart_status
${CART_ITEM_DINE_TYPE_ICON}               id=sapobase:id/img_dine_type
${CART_ITEM_TOTAL_PRICE}                  id=sapobase:id/tv_cart_total
${CART_ITEM_CUSTOMER_NAME}                id=sapobase:id/tv_customer_name
${CART_ITEM_CREATED_TIME}                 id=sapobase:id/tv_created_time
${CART_ITEM_ITEM_COUNT}                   id=sapobase:id/tv_item_count

# React Native accessibility
${CART_LIST_CONTAINER_ACC}                //android.widget.ScrollView[@content-desc="cart_list_container"]
${CART_ITEM_BY_INDEX}                     //android.widget.LinearLayout[@resource-id="sapobase:id/rv_cart_list"]/android.widget.FrameLayout[%d]

# Create cart button
${CART_CREATE_BUTTON}                     id=sapobase:id/btn_create_cart
${CART_CREATE_FAB}                        id=sapobase:id/fab_create_cart

# ------------------------------------------------------------------------------
# CREATE/UPDATE CART SCREEN LOCATORS (Man hinh tao/sua don hang)
# ------------------------------------------------------------------------------
${CREATE_CART_CONTAINER}                  id=sapobase:id/create_cart_container
${CREATE_CART_HEADER}                     id=sapobase:id/tv_create_cart_header
${CREATE_CART_BACK_BUTTON}                id=sapobase:id/btn_cart_back

# Dine type selector
${CART_DINE_TYPE_SELECTOR}                id=sapobase:id/layout_dine_type
${CART_DINE_TYPE_DINE_IN}                 id=sapobase:id/btn_dine_in
${CART_DINE_TYPE_TAKE_AWAY}               id=sapobase:id/btn_take_away
${CART_DINE_TYPE_SHIPPING}                id=sapobase:id/btn_shipping

# Table selection (for dine-in)
${CART_TABLE_SELECTOR}                    id=sapobase:id/layout_table_selector
${CART_TABLE_SELECTED}                    id=sapobase:id/tv_selected_table
${CART_TABLE_CHANGE_BUTTON}               id=sapobase:id/btn_change_table

# Customer section
${CART_CUSTOMER_SECTION}                  id=sapobase:id/layout_customer
${CART_CUSTOMER_ADD_BUTTON}               id=sapobase:id/btn_add_customer
${CART_CUSTOMER_NAME}                     id=sapobase:id/tv_cart_customer_name
${CART_CUSTOMER_PHONE}                    id=sapobase:id/tv_cart_customer_phone
${CART_CUSTOMER_COUNT}                    id=sapobase:id/tv_customer_count
${CART_CUSTOMER_COUNT_INCREASE}           id=sapobase:id/btn_customer_increase
${CART_CUSTOMER_COUNT_DECREASE}           id=sapobase:id/btn_customer_decrease

# Items section
${CART_ITEMS_SECTION}                     id=sapobase:id/layout_cart_items
${CART_ITEMS_LIST}                        id=sapobase:id/rv_cart_items
${CART_ITEMS_EMPTY}                       id=sapobase:id/tv_no_items
${CART_ADD_ITEMS_BUTTON}                  id=sapobase:id/btn_add_items

# Cart item row
${CART_ITEM_ROW}                          id=sapobase:id/item_cart_row
${CART_ITEM_NAME}                         id=sapobase:id/tv_item_name
${CART_ITEM_PRICE}                        id=sapobase:id/tv_item_price
${CART_ITEM_QUANTITY}                     id=sapobase:id/tv_item_quantity
${CART_ITEM_QUANTITY_INCREASE}            id=sapobase:id/btn_item_increase
${CART_ITEM_QUANTITY_DECREASE}            id=sapobase:id/btn_item_decrease
${CART_ITEM_DELETE_BUTTON}                id=sapobase:id/btn_item_delete
${CART_ITEM_SUBTOTAL}                     id=sapobase:id/tv_item_subtotal
${CART_ITEM_DISCOUNT_LABEL}               id=sapobase:id/tv_item_discount
${CART_ITEM_MODIFIER_LABEL}               id=sapobase:id/tv_item_modifiers
${CART_ITEM_NOTE}                         id=sapobase:id/tv_item_note

# Dynamic cart item by index
${CART_ITEM_ROW_BY_INDEX}                 //android.widget.LinearLayout[@resource-id="sapobase:id/rv_cart_items"]/android.widget.FrameLayout[%d]

# Swipe to delete
${CART_ITEM_SWIPE_DELETE}                 id=sapobase:id/swipe_delete_action

# Note section
${CART_NOTE_SECTION}                      id=sapobase:id/layout_cart_note
${CART_NOTE_INPUT}                        id=sapobase:id/edt_cart_note
${CART_NOTE_ADD_BUTTON}                   id=sapobase:id/btn_add_note

# Discount section
${CART_DISCOUNT_SECTION}                  id=sapobase:id/layout_cart_discount
${CART_DISCOUNT_ADD_BUTTON}               id=sapobase:id/btn_add_discount
${CART_DISCOUNT_LABEL}                    id=sapobase:id/tv_discount_label
${CART_DISCOUNT_VALUE}                    id=sapobase:id/tv_discount_value
${CART_DISCOUNT_REMOVE_BUTTON}            id=sapobase:id/btn_remove_discount

# Summary section
${CART_SUMMARY_SECTION}                   id=sapobase:id/layout_cart_summary
${CART_SUMMARY_SUBTOTAL_LABEL}            id=sapobase:id/tv_subtotal_label
${CART_SUMMARY_SUBTOTAL_VALUE}            id=sapobase:id/tv_subtotal_value
${CART_SUMMARY_DISCOUNT_LABEL}            id=sapobase:id/tv_summary_discount_label
${CART_SUMMARY_DISCOUNT_VALUE}            id=sapobase:id/tv_summary_discount_value
${CART_SUMMARY_TAX_LABEL}                 id=sapobase:id/tv_tax_label
${CART_SUMMARY_TAX_VALUE}                 id=sapobase:id/tv_tax_value
${CART_SUMMARY_SERVICE_FEE_LABEL}         id=sapobase:id/tv_service_fee_label
${CART_SUMMARY_SERVICE_FEE_VALUE}         id=sapobase:id/tv_service_fee_value
${CART_SUMMARY_TOTAL_LABEL}               id=sapobase:id/tv_total_label
${CART_SUMMARY_TOTAL_VALUE}               id=sapobase:id/tv_total_value

# Footer buttons
${CART_FOOTER_SECTION}                    id=sapobase:id/layout_cart_footer
${CART_SAVE_BUTTON}                       id=sapobase:id/btn_save_cart
${CART_CHECKOUT_BUTTON}                   id=sapobase:id/btn_checkout
${CART_PAY_BUTTON}                        id=sapobase:id/btn_pay
${CART_MORE_OPTIONS_BUTTON}               id=sapobase:id/btn_more_options

# ------------------------------------------------------------------------------
# DETAIL CART ITEM SCREEN LOCATORS (Chi tiet san pham trong gio hang)
# ------------------------------------------------------------------------------
${DETAIL_ITEM_CONTAINER}                  id=sapobase:id/detail_item_container
${DETAIL_ITEM_HEADER}                     id=sapobase:id/tv_detail_item_header
${DETAIL_ITEM_BACK_BUTTON}                id=sapobase:id/btn_detail_back
${DETAIL_ITEM_IMAGE}                      id=sapobase:id/img_item_detail
${DETAIL_ITEM_NAME}                       id=sapobase:id/tv_detail_item_name
${DETAIL_ITEM_PRICE}                      id=sapobase:id/tv_detail_item_price
${DETAIL_ITEM_QUANTITY}                   id=sapobase:id/tv_detail_quantity
${DETAIL_ITEM_QUANTITY_INCREASE}          id=sapobase:id/btn_detail_increase
${DETAIL_ITEM_QUANTITY_DECREASE}          id=sapobase:id/btn_detail_decrease

# Modifiers section
${DETAIL_ITEM_MODIFIERS_SECTION}          id=sapobase:id/layout_modifiers
${DETAIL_ITEM_MODIFIER_GROUP}             id=sapobase:id/layout_modifier_group
${DETAIL_ITEM_MODIFIER_OPTION}            id=sapobase:id/item_modifier_option
${DETAIL_ITEM_MODIFIER_CHECKBOX}          id=sapobase:id/cb_modifier

# Item discount
${DETAIL_ITEM_DISCOUNT_SECTION}           id=sapobase:id/layout_item_discount
${DETAIL_ITEM_DISCOUNT_TYPE}              id=sapobase:id/spinner_discount_type
${DETAIL_ITEM_DISCOUNT_VALUE_INPUT}       id=sapobase:id/edt_discount_value
${DETAIL_ITEM_DISCOUNT_APPLY}             id=sapobase:id/btn_apply_discount

# Item note
${DETAIL_ITEM_NOTE_SECTION}               id=sapobase:id/layout_item_note
${DETAIL_ITEM_NOTE_INPUT}                 id=sapobase:id/edt_item_note

# Time-based pricing (for hourly items)
${DETAIL_ITEM_TIME_SECTION}               id=sapobase:id/layout_time_pricing
${DETAIL_ITEM_START_TIME}                 id=sapobase:id/tv_start_time
${DETAIL_ITEM_END_TIME}                   id=sapobase:id/tv_end_time
${DETAIL_ITEM_DURATION}                   id=sapobase:id/tv_duration
${DETAIL_ITEM_TIME_SUBTOTAL}              id=sapobase:id/tv_time_subtotal

# Footer
${DETAIL_ITEM_SUBTOTAL}                   id=sapobase:id/tv_detail_subtotal
${DETAIL_ITEM_CONFIRM_BUTTON}             id=sapobase:id/btn_confirm_item
${DETAIL_ITEM_REMOVE_BUTTON}              id=sapobase:id/btn_remove_item

# ------------------------------------------------------------------------------
# SELECT ITEMS SCREEN LOCATORS (Chon san pham)
# ------------------------------------------------------------------------------
${SELECT_ITEMS_CONTAINER}                 id=sapobase:id/select_items_container
${SELECT_ITEMS_HEADER}                    id=sapobase:id/tv_select_items_header
${SELECT_ITEMS_BACK_BUTTON}               id=sapobase:id/btn_select_back
${SELECT_ITEMS_SEARCH_INPUT}              id=sapobase:id/edt_search_items
${SELECT_ITEMS_CATEGORY_LIST}             id=sapobase:id/rv_categories
${SELECT_ITEMS_PRODUCTS_LIST}             id=sapobase:id/rv_products
${SELECT_ITEMS_CART_BADGE}                id=sapobase:id/badge_cart_count
${SELECT_ITEMS_VIEW_CART_BUTTON}          id=sapobase:id/btn_view_cart

# Product item
${SELECT_PRODUCT_ITEM}                    id=sapobase:id/item_product
${SELECT_PRODUCT_IMAGE}                   id=sapobase:id/img_product
${SELECT_PRODUCT_NAME}                    id=sapobase:id/tv_product_name
${SELECT_PRODUCT_PRICE}                   id=sapobase:id/tv_product_price
${SELECT_PRODUCT_ADD_BUTTON}              id=sapobase:id/btn_add_product

# ------------------------------------------------------------------------------
# DISCOUNT SELECTION SCREEN LOCATORS
# ------------------------------------------------------------------------------
${DISCOUNT_DIALOG_CONTAINER}              id=sapobase:id/dialog_discount
${DISCOUNT_DIALOG_HEADER}                 id=sapobase:id/tv_discount_header
${DISCOUNT_LIST}                          id=sapobase:id/rv_discounts
${DISCOUNT_ITEM}                          id=sapobase:id/item_discount
${DISCOUNT_ITEM_NAME}                     id=sapobase:id/tv_discount_name
${DISCOUNT_ITEM_VALUE}                    id=sapobase:id/tv_discount_percent
${DISCOUNT_MANUAL_INPUT}                  id=sapobase:id/edt_manual_discount
${DISCOUNT_TYPE_PERCENTAGE}               id=sapobase:id/rb_percentage
${DISCOUNT_TYPE_FIXED}                    id=sapobase:id/rb_fixed
${DISCOUNT_APPLY_BUTTON}                  id=sapobase:id/btn_apply_discount
${DISCOUNT_CANCEL_BUTTON}                 id=sapobase:id/btn_cancel_discount

# ------------------------------------------------------------------------------
# TABLE SELECTION SCREEN LOCATORS (Chon ban)
# ------------------------------------------------------------------------------
${TABLE_DIALOG_CONTAINER}                 id=sapobase:id/dialog_table
${TABLE_DIALOG_HEADER}                    id=sapobase:id/tv_table_header
${TABLE_AREA_LIST}                        id=sapobase:id/rv_areas
${TABLE_LIST}                             id=sapobase:id/rv_tables
${TABLE_ITEM}                             id=sapobase:id/item_table
${TABLE_ITEM_NUMBER}                      id=sapobase:id/tv_table_number
${TABLE_ITEM_STATUS}                      id=sapobase:id/tv_table_status
${TABLE_CONFIRM_BUTTON}                   id=sapobase:id/btn_confirm_table
${TABLE_CANCEL_BUTTON}                    id=sapobase:id/btn_cancel_table

# ------------------------------------------------------------------------------
# CUSTOMER SELECTION SCREEN LOCATORS
# ------------------------------------------------------------------------------
${CUSTOMER_DIALOG_CONTAINER}              id=sapobase:id/dialog_customer
${CUSTOMER_DIALOG_HEADER}                 id=sapobase:id/tv_customer_header
${CUSTOMER_SEARCH_INPUT}                  id=sapobase:id/edt_search_customer
${CUSTOMER_LIST}                          id=sapobase:id/rv_customers
${CUSTOMER_ITEM}                          id=sapobase:id/item_customer
${CUSTOMER_ITEM_NAME}                     id=sapobase:id/tv_cust_name
${CUSTOMER_ITEM_PHONE}                    id=sapobase:id/tv_cust_phone
${CUSTOMER_ADD_NEW_BUTTON}                id=sapobase:id/btn_add_new_customer
${CUSTOMER_CONFIRM_BUTTON}                id=sapobase:id/btn_confirm_customer
${CUSTOMER_CANCEL_BUTTON}                 id=sapobase:id/btn_cancel_customer

# ------------------------------------------------------------------------------
# SHIPPING ADDRESS SCREEN LOCATORS
# ------------------------------------------------------------------------------
${SHIPPING_SECTION}                       id=sapobase:id/layout_shipping
${SHIPPING_ADDRESS_INPUT}                 id=sapobase:id/edt_shipping_address
${SHIPPING_PHONE_INPUT}                   id=sapobase:id/edt_shipping_phone
${SHIPPING_NAME_INPUT}                    id=sapobase:id/edt_shipping_name
${SHIPPING_CARRIER_SELECTOR}              id=sapobase:id/spinner_carrier
${SHIPPING_FEE_INPUT}                     id=sapobase:id/edt_shipping_fee

# ------------------------------------------------------------------------------
# CONFIRMATION DIALOGS
# ------------------------------------------------------------------------------
${CART_CONFIRM_DELETE_DIALOG}             id=sapobase:id/dialog_confirm_delete
${CART_CONFIRM_DELETE_MESSAGE}            id=sapobase:id/tv_confirm_message
${CART_CONFIRM_DELETE_YES}                id=sapobase:id/btn_confirm_yes
${CART_CONFIRM_DELETE_NO}                 id=sapobase:id/btn_confirm_no

${CART_UNSAVED_CHANGES_DIALOG}            id=sapobase:id/dialog_unsaved_changes
${CART_UNSAVED_SAVE_BUTTON}               id=sapobase:id/btn_save_changes
${CART_UNSAVED_DISCARD_BUTTON}            id=sapobase:id/btn_discard_changes

# ------------------------------------------------------------------------------
# SUCCESS/ERROR MESSAGES
# ------------------------------------------------------------------------------
${CART_SUCCESS_TOAST}                     //android.widget.Toast[1]
${CART_ERROR_MESSAGE}                     id=sapobase:id/tv_cart_error
${CART_VALIDATION_ERROR}                  id=sapobase:id/tv_validation_error
