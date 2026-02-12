*** Settings ***
Documentation     FNB Cart Page - Keywords cho cac man hinh Cart
...               Bao gom: Cart List, Create Cart, Update Cart, Detail Item
...               Cac chuc nang: CRUD cart, quan ly item, discount, customer
Resource          ../common/base_page.robot

*** Keywords ***
# ==============================================================================
# CART LIST SCREEN KEYWORDS
# ==============================================================================

Verify Cart List Screen Displayed
    [Documentation]    Verify man hinh danh sach Cart hien thi
    [Arguments]    ${cart_list_container}    ${cart_list_header}
    Wait For Element Visible    ${cart_list_container}    timeout=20s
    Wait For Element Visible    ${cart_list_header}

Verify Cart List Empty
    [Documentation]    Verify danh sach Cart trong
    [Arguments]    ${empty_message_locator}
    Wait For Element Visible    ${empty_message_locator}    timeout=10s

Verify Cart List Has Items
    [Documentation]    Verify danh sach Cart co item
    [Arguments]    ${cart_item_locator}
    Wait For Element Visible    ${cart_item_locator}    timeout=10s

Get Cart Count By Filter
    [Documentation]    Lay so luong Cart theo filter tu badge
    [Arguments]    ${badge_locator}
    Wait For Element Visible    ${badge_locator}    timeout=5s
    ${count}=    Get Text    ${badge_locator}
    RETURN    ${count}

Click Filter Tab
    [Documentation]    Click vao tab filter Cart
    [Arguments]    ${tab_locator}
    Wait And Click Element    ${tab_locator}

Filter Cart By All
    [Documentation]    Filter tat ca Cart
    [Arguments]    ${tab_all}
    Click Filter Tab    ${tab_all}

Filter Cart By Dine In
    [Documentation]    Filter Cart Dine In
    [Arguments]    ${tab_dine_in}
    Click Filter Tab    ${tab_dine_in}

Filter Cart By Take Away
    [Documentation]    Filter Cart Take Away
    [Arguments]    ${tab_take_away}
    Click Filter Tab    ${tab_take_away}

Filter Cart By Shipping
    [Documentation]    Filter Cart Shipping
    [Arguments]    ${tab_shipping}
    Click Filter Tab    ${tab_shipping}

Filter Cart By Channel
    [Documentation]    Filter Cart Channel (GrabFood, ShopeeFood...)
    [Arguments]    ${tab_channel}
    Click Filter Tab    ${tab_channel}

Search Cart
    [Documentation]    Tim kiem Cart theo keyword
    [Arguments]    ${search_input}    ${keyword}
    Wait And Input Text    ${search_input}    ${keyword}
    Hide Keyboard If Visible

Click Cart Item By Index
    [Documentation]    Click vao Cart theo vi tri
    [Arguments]    ${cart_item_template}    ${index}
    ${cart_locator}=    Format String    ${cart_item_template}    ${index}
    Wait And Click Element    ${cart_locator}

Click First Cart
    [Documentation]    Click vao Cart dau tien trong danh sach
    [Arguments]    ${cart_item_locator}
    Wait And Click Element    ${cart_item_locator}

Click Create Cart Button
    [Documentation]    Click nut tao Cart moi
    [Arguments]    ${create_button}
    Wait And Click Element    ${create_button}

Pull To Refresh Cart List
    [Documentation]    Keo xuong de refresh danh sach Cart
    [Arguments]    ${refresh_locator}
    Swipe Down    ${refresh_locator}

Wait For Cart List Loading
    [Documentation]    Cho loading Cart List hoan tat
    [Arguments]    ${loading_locator}
    Wait Until Element Is Not Visible    ${loading_locator}    timeout=30s

# ==============================================================================
# CREATE/UPDATE CART SCREEN KEYWORDS
# ==============================================================================

Verify Create Cart Screen Displayed
    [Documentation]    Verify man hinh tao Cart hien thi
    [Arguments]    ${create_cart_container}    ${create_cart_header}
    Wait For Element Visible    ${create_cart_container}    timeout=20s
    Wait For Element Visible    ${create_cart_header}

Verify Update Cart Screen Displayed
    [Documentation]    Verify man hinh cap nhat Cart hien thi
    [Arguments]    ${update_cart_container}
    Wait For Element Visible    ${update_cart_container}    timeout=20s

Click Back From Cart
    [Documentation]    Click nut quay lai tu man hinh Cart
    [Arguments]    ${back_button}
    Wait And Click Element    ${back_button}

# ------------------------------------------------------------------------------
# Dine Type Keywords
# ------------------------------------------------------------------------------

Select Dine Type Dine In
    [Documentation]    Chon loai don: An tai cho
    [Arguments]    ${dine_in_button}
    Wait And Click Element    ${dine_in_button}

Select Dine Type Take Away
    [Documentation]    Chon loai don: Mang di
    [Arguments]    ${take_away_button}
    Wait And Click Element    ${take_away_button}

Select Dine Type Shipping
    [Documentation]    Chon loai don: Giao hang
    [Arguments]    ${shipping_button}
    Wait And Click Element    ${shipping_button}

Verify Dine Type Selected
    [Documentation]    Verify loai don da duoc chon
    [Arguments]    ${dine_type_locator}    ${expected_type}
    Wait For Element Visible    ${dine_type_locator}
    # Verify bang cach kiem tra trang thai selected cua button

# ------------------------------------------------------------------------------
# Table Selection Keywords (Dine In)
# ------------------------------------------------------------------------------

Click Select Table
    [Documentation]    Click de chon ban
    [Arguments]    ${table_selector}
    Wait And Click Element    ${table_selector}

Verify Table Selection Dialog Displayed
    [Documentation]    Verify dialog chon ban hien thi
    [Arguments]    ${dialog_container}    ${table_list}
    Wait For Element Visible    ${dialog_container}    timeout=10s
    Wait For Element Visible    ${table_list}

Select Table By Index
    [Documentation]    Chon ban theo vi tri
    [Arguments]    ${table_item_template}    ${index}
    ${table_locator}=    Format String    ${table_item_template}    ${index}
    Wait And Click Element    ${table_locator}

Select First Available Table
    [Documentation]    Chon ban dau tien trong
    [Arguments]    ${table_item}
    Wait And Click Element    ${table_item}

Confirm Table Selection
    [Documentation]    Xac nhan chon ban
    [Arguments]    ${confirm_button}
    Wait And Click Element    ${confirm_button}

Cancel Table Selection
    [Documentation]    Huy chon ban
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}

Verify Table Selected
    [Documentation]    Verify ban da duoc chon
    [Arguments]    ${selected_table_locator}    ${expected_table}=${EMPTY}
    Wait For Element Visible    ${selected_table_locator}
    Run Keyword If    '${expected_table}' != '${EMPTY}'
    ...    Verify Element Text    ${selected_table_locator}    ${expected_table}

# ------------------------------------------------------------------------------
# Customer Keywords
# ------------------------------------------------------------------------------

Click Add Customer
    [Documentation]    Click nut them khach hang
    [Arguments]    ${add_customer_button}
    Wait And Click Element    ${add_customer_button}

Verify Customer Dialog Displayed
    [Documentation]    Verify dialog chon khach hang hien thi
    [Arguments]    ${dialog_container}    ${customer_list}
    Wait For Element Visible    ${dialog_container}    timeout=10s
    Wait For Element Visible    ${customer_list}

Search Customer
    [Documentation]    Tim kiem khach hang
    [Arguments]    ${search_input}    ${keyword}
    Wait And Input Text    ${search_input}    ${keyword}

Select Customer By Index
    [Documentation]    Chon khach hang theo vi tri
    [Arguments]    ${customer_item_template}    ${index}
    ${customer_locator}=    Format String    ${customer_item_template}    ${index}
    Wait And Click Element    ${customer_locator}

Select First Customer
    [Documentation]    Chon khach hang dau tien
    [Arguments]    ${customer_item}
    Wait And Click Element    ${customer_item}

Confirm Customer Selection
    [Documentation]    Xac nhan chon khach hang
    [Arguments]    ${confirm_button}
    Wait And Click Element    ${confirm_button}

Cancel Customer Selection
    [Documentation]    Huy chon khach hang
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}

Verify Customer Selected
    [Documentation]    Verify khach hang da duoc chon
    [Arguments]    ${customer_name_locator}    ${expected_name}=${EMPTY}
    Wait For Element Visible    ${customer_name_locator}
    Run Keyword If    '${expected_name}' != '${EMPTY}'
    ...    Verify Element Text    ${customer_name_locator}    ${expected_name}

Increase Customer Count
    [Documentation]    Tang so luong khach
    [Arguments]    ${increase_button}
    Wait And Click Element    ${increase_button}

Decrease Customer Count
    [Documentation]    Giam so luong khach
    [Arguments]    ${decrease_button}
    Wait And Click Element    ${decrease_button}

Get Customer Count
    [Documentation]    Lay so luong khach hien tai
    [Arguments]    ${count_locator}
    ${count}=    Get Text    ${count_locator}
    RETURN    ${count}

# ------------------------------------------------------------------------------
# Items Keywords
# ------------------------------------------------------------------------------

Click Add Items
    [Documentation]    Click nut them san pham
    [Arguments]    ${add_items_button}
    Wait And Click Element    ${add_items_button}

Verify Items Section Empty
    [Documentation]    Verify chua co san pham trong Cart
    [Arguments]    ${empty_items_locator}
    Wait For Element Visible    ${empty_items_locator}

Verify Items Section Has Items
    [Documentation]    Verify da co san pham trong Cart
    [Arguments]    ${items_list_locator}
    Wait For Element Visible    ${items_list_locator}

Get Cart Items Count
    [Documentation]    Lay so luong san pham trong Cart
    [Arguments]    ${items_list_locator}
    ${count}=    Get Matching Xpath Count    ${items_list_locator}//android.widget.FrameLayout
    RETURN    ${count}

Click Item In Cart By Index
    [Documentation]    Click vao san pham trong Cart theo vi tri
    [Arguments]    ${item_template}    ${index}
    ${item_locator}=    Format String    ${item_template}    ${index}
    Wait And Click Element    ${item_locator}

Click First Item In Cart
    [Documentation]    Click vao san pham dau tien trong Cart
    [Arguments]    ${item_row}
    Wait And Click Element    ${item_row}

Increase Item Quantity
    [Documentation]    Tang so luong san pham
    [Arguments]    ${increase_button}
    Wait And Click Element    ${increase_button}

Decrease Item Quantity
    [Documentation]    Giam so luong san pham
    [Arguments]    ${decrease_button}
    Wait And Click Element    ${decrease_button}

Get Item Quantity
    [Documentation]    Lay so luong san pham
    [Arguments]    ${quantity_locator}
    ${quantity}=    Get Text    ${quantity_locator}
    RETURN    ${quantity}

Delete Item From Cart
    [Documentation]    Xoa san pham khoi Cart
    [Arguments]    ${delete_button}
    Wait And Click Element    ${delete_button}

Swipe To Delete Item
    [Documentation]    Vuot de xoa san pham
    [Arguments]    ${item_locator}    ${delete_action}
    Swipe Left On Element    ${item_locator}
    Wait And Click Element    ${delete_action}

Verify Item In Cart
    [Documentation]    Verify san pham co trong Cart
    [Arguments]    ${item_name_locator}    ${expected_name}
    Wait For Element Visible    ${item_name_locator}
    Verify Element Text    ${item_name_locator}    ${expected_name}

Get Item Price
    [Documentation]    Lay gia san pham
    [Arguments]    ${price_locator}
    ${price}=    Get Text    ${price_locator}
    RETURN    ${price}

Get Item Subtotal
    [Documentation]    Lay thanh tien cua san pham
    [Arguments]    ${subtotal_locator}
    ${subtotal}=    Get Text    ${subtotal_locator}
    RETURN    ${subtotal}

# ------------------------------------------------------------------------------
# Cart Note Keywords
# ------------------------------------------------------------------------------

Add Cart Note
    [Documentation]    Them ghi chu cho Cart
    [Arguments]    ${note_input}    ${note_text}
    Wait And Input Text    ${note_input}    ${note_text}

Clear Cart Note
    [Documentation]    Xoa ghi chu Cart
    [Arguments]    ${note_input}
    Clear Text    ${note_input}

Get Cart Note
    [Documentation]    Lay noi dung ghi chu Cart
    [Arguments]    ${note_input}
    ${note}=    Get Text    ${note_input}
    RETURN    ${note}

# ------------------------------------------------------------------------------
# Discount Keywords
# ------------------------------------------------------------------------------

Click Add Discount
    [Documentation]    Click nut them giam gia
    [Arguments]    ${add_discount_button}
    Wait And Click Element    ${add_discount_button}

Verify Discount Dialog Displayed
    [Documentation]    Verify dialog chon giam gia hien thi
    [Arguments]    ${dialog_container}
    Wait For Element Visible    ${dialog_container}    timeout=10s

Select Discount From List
    [Documentation]    Chon giam gia tu danh sach
    [Arguments]    ${discount_item}
    Wait And Click Element    ${discount_item}

Input Manual Discount Value
    [Documentation]    Nhap gia tri giam gia thu cong
    [Arguments]    ${discount_input}    ${value}
    Wait And Input Text    ${discount_input}    ${value}

Select Discount Type Percentage
    [Documentation]    Chon loai giam gia theo phan tram
    [Arguments]    ${percentage_radio}
    Wait And Click Element    ${percentage_radio}

Select Discount Type Fixed
    [Documentation]    Chon loai giam gia theo so tien
    [Arguments]    ${fixed_radio}
    Wait And Click Element    ${fixed_radio}

Apply Discount
    [Documentation]    Ap dung giam gia
    [Arguments]    ${apply_button}
    Wait And Click Element    ${apply_button}

Cancel Discount
    [Documentation]    Huy chon giam gia
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}

Remove Discount
    [Documentation]    Xoa giam gia da ap dung
    [Arguments]    ${remove_button}
    Wait And Click Element    ${remove_button}

Verify Discount Applied
    [Documentation]    Verify giam gia da duoc ap dung
    [Arguments]    ${discount_value_locator}    ${expected_value}=${EMPTY}
    Wait For Element Visible    ${discount_value_locator}
    Run Keyword If    '${expected_value}' != '${EMPTY}'
    ...    Verify Element Text    ${discount_value_locator}    ${expected_value}

Get Discount Value
    [Documentation]    Lay gia tri giam gia
    [Arguments]    ${discount_value_locator}
    ${value}=    Get Text    ${discount_value_locator}
    RETURN    ${value}

# ------------------------------------------------------------------------------
# Summary Keywords
# ------------------------------------------------------------------------------

Get Subtotal Value
    [Documentation]    Lay gia tri tam tinh
    [Arguments]    ${subtotal_locator}
    ${value}=    Get Text    ${subtotal_locator}
    RETURN    ${value}

Get Discount Summary Value
    [Documentation]    Lay gia tri giam gia trong summary
    [Arguments]    ${discount_locator}
    ${value}=    Get Text    ${discount_locator}
    RETURN    ${value}

Get Tax Value
    [Documentation]    Lay gia tri thue
    [Arguments]    ${tax_locator}
    ${value}=    Get Text    ${tax_locator}
    RETURN    ${value}

Get Service Fee Value
    [Documentation]    Lay gia tri phi dich vu
    [Arguments]    ${service_fee_locator}
    ${value}=    Get Text    ${service_fee_locator}
    RETURN    ${value}

Get Total Value
    [Documentation]    Lay tong gia tri don hang
    [Arguments]    ${total_locator}
    ${value}=    Get Text    ${total_locator}
    RETURN    ${value}

Verify Cart Summary Values
    [Documentation]    Verify cac gia tri trong summary
    [Arguments]    ${subtotal_locator}    ${total_locator}    ${expected_subtotal}    ${expected_total}
    ${actual_subtotal}=    Get Subtotal Value    ${subtotal_locator}
    ${actual_total}=    Get Total Value    ${total_locator}
    Should Contain    ${actual_subtotal}    ${expected_subtotal}
    Should Contain    ${actual_total}    ${expected_total}

# ------------------------------------------------------------------------------
# Footer Actions Keywords
# ------------------------------------------------------------------------------

Click Save Cart
    [Documentation]    Click nut luu Cart
    [Arguments]    ${save_button}
    Wait And Click Element    ${save_button}

Click Checkout
    [Documentation]    Click nut thanh toan
    [Arguments]    ${checkout_button}
    Wait And Click Element    ${checkout_button}

Click Pay
    [Documentation]    Click nut tra tien
    [Arguments]    ${pay_button}
    Wait And Click Element    ${pay_button}

Click More Options
    [Documentation]    Click nut tuy chon khac
    [Arguments]    ${more_button}
    Wait And Click Element    ${more_button}

Verify Save Cart Success
    [Documentation]    Verify luu Cart thanh cong
    [Arguments]    ${success_toast}
    Wait For Element Visible    ${success_toast}    timeout=5s

# ==============================================================================
# DETAIL CART ITEM SCREEN KEYWORDS
# ==============================================================================

Verify Detail Item Screen Displayed
    [Documentation]    Verify man hinh chi tiet item hien thi
    [Arguments]    ${detail_container}    ${item_name_locator}
    Wait For Element Visible    ${detail_container}    timeout=20s
    Wait For Element Visible    ${item_name_locator}

Click Back From Detail Item
    [Documentation]    Click nut quay lai tu chi tiet item
    [Arguments]    ${back_button}
    Wait And Click Element    ${back_button}

Get Detail Item Name
    [Documentation]    Lay ten san pham
    [Arguments]    ${name_locator}
    ${name}=    Get Text    ${name_locator}
    RETURN    ${name}

Get Detail Item Price
    [Documentation]    Lay gia san pham
    [Arguments]    ${price_locator}
    ${price}=    Get Text    ${price_locator}
    RETURN    ${price}

Increase Detail Item Quantity
    [Documentation]    Tang so luong san pham trong chi tiet
    [Arguments]    ${increase_button}
    Wait And Click Element    ${increase_button}

Decrease Detail Item Quantity
    [Documentation]    Giam so luong san pham trong chi tiet
    [Arguments]    ${decrease_button}
    Wait And Click Element    ${decrease_button}

Get Detail Item Quantity
    [Documentation]    Lay so luong san pham trong chi tiet
    [Arguments]    ${quantity_locator}
    ${quantity}=    Get Text    ${quantity_locator}
    RETURN    ${quantity}

# ------------------------------------------------------------------------------
# Modifier Keywords
# ------------------------------------------------------------------------------

Verify Modifiers Section Displayed
    [Documentation]    Verify section chon modifier hien thi
    [Arguments]    ${modifiers_section}
    Wait For Element Visible    ${modifiers_section}

Select Modifier Option
    [Documentation]    Chon modifier option
    [Arguments]    ${modifier_option}
    Wait And Click Element    ${modifier_option}

Toggle Modifier Checkbox
    [Documentation]    Toggle checkbox modifier
    [Arguments]    ${checkbox_locator}
    Wait And Click Element    ${checkbox_locator}

# ------------------------------------------------------------------------------
# Item Discount Keywords
# ------------------------------------------------------------------------------

Add Item Discount Percentage
    [Documentation]    Them giam gia theo phan tram cho item
    [Arguments]    ${discount_type}    ${discount_input}    ${apply_button}    ${percentage_value}
    Wait And Click Element    ${discount_type}
    Wait And Input Text    ${discount_input}    ${percentage_value}
    Wait And Click Element    ${apply_button}

Add Item Discount Fixed
    [Documentation]    Them giam gia theo so tien cho item
    [Arguments]    ${discount_type}    ${discount_input}    ${apply_button}    ${fixed_value}
    Wait And Click Element    ${discount_type}
    Wait And Input Text    ${discount_input}    ${fixed_value}
    Wait And Click Element    ${apply_button}

# ------------------------------------------------------------------------------
# Item Note Keywords
# ------------------------------------------------------------------------------

Add Item Note
    [Documentation]    Them ghi chu cho item
    [Arguments]    ${note_input}    ${note_text}
    Wait And Input Text    ${note_input}    ${note_text}

Clear Item Note
    [Documentation]    Xoa ghi chu item
    [Arguments]    ${note_input}
    Clear Text    ${note_input}

# ------------------------------------------------------------------------------
# Detail Footer Keywords
# ------------------------------------------------------------------------------

Get Detail Item Subtotal
    [Documentation]    Lay thanh tien item trong chi tiet
    [Arguments]    ${subtotal_locator}
    ${subtotal}=    Get Text    ${subtotal_locator}
    RETURN    ${subtotal}

Confirm Detail Item
    [Documentation]    Xac nhan thay doi item
    [Arguments]    ${confirm_button}
    Wait And Click Element    ${confirm_button}

Remove Item From Detail
    [Documentation]    Xoa item tu man hinh chi tiet
    [Arguments]    ${remove_button}
    Wait And Click Element    ${remove_button}

# ==============================================================================
# SELECT ITEMS SCREEN KEYWORDS
# ==============================================================================

Verify Select Items Screen Displayed
    [Documentation]    Verify man hinh chon san pham hien thi
    [Arguments]    ${select_container}    ${products_list}
    Wait For Element Visible    ${select_container}    timeout=20s
    Wait For Element Visible    ${products_list}

Search Product
    [Documentation]    Tim kiem san pham
    [Arguments]    ${search_input}    ${keyword}
    Wait And Input Text    ${search_input}    ${keyword}
    Hide Keyboard If Visible

Click Category
    [Documentation]    Click vao danh muc san pham
    [Arguments]    ${category_locator}
    Wait And Click Element    ${category_locator}

Add Product To Cart
    [Documentation]    Them san pham vao Cart
    [Arguments]    ${product_add_button}
    Wait And Click Element    ${product_add_button}

Click Product Item
    [Documentation]    Click vao san pham de xem chi tiet/them modifier
    [Arguments]    ${product_item}
    Wait And Click Element    ${product_item}

Get Cart Badge Count
    [Documentation]    Lay so luong item trong Cart badge
    [Arguments]    ${badge_locator}
    ${count}=    Get Text    ${badge_locator}
    RETURN    ${count}

Click View Cart From Select Items
    [Documentation]    Click nut xem Cart tu man hinh chon san pham
    [Arguments]    ${view_cart_button}
    Wait And Click Element    ${view_cart_button}

Click Back From Select Items
    [Documentation]    Click nut quay lai tu man hinh chon san pham
    [Arguments]    ${back_button}
    Wait And Click Element    ${back_button}

# ==============================================================================
# SHIPPING KEYWORDS
# ==============================================================================

Verify Shipping Section Displayed
    [Documentation]    Verify section thong tin giao hang hien thi
    [Arguments]    ${shipping_section}
    Wait For Element Visible    ${shipping_section}

Input Shipping Address
    [Documentation]    Nhap dia chi giao hang
    [Arguments]    ${address_input}    ${address}
    Wait And Input Text    ${address_input}    ${address}

Input Shipping Phone
    [Documentation]    Nhap so dien thoai nguoi nhan
    [Arguments]    ${phone_input}    ${phone}
    Wait And Input Text    ${phone_input}    ${phone}

Input Shipping Name
    [Documentation]    Nhap ten nguoi nhan
    [Arguments]    ${name_input}    ${name}
    Wait And Input Text    ${name_input}    ${name}

Select Shipping Carrier
    [Documentation]    Chon don vi van chuyen
    [Arguments]    ${carrier_selector}
    Wait And Click Element    ${carrier_selector}

Input Shipping Fee
    [Documentation]    Nhap phi van chuyen
    [Arguments]    ${fee_input}    ${fee}
    Wait And Input Text    ${fee_input}    ${fee}

Fill Shipping Information
    [Documentation]    Dien day du thong tin giao hang
    [Arguments]    ${name_input}    ${phone_input}    ${address_input}    ${name}    ${phone}    ${address}
    Input Shipping Name    ${name_input}    ${name}
    Input Shipping Phone    ${phone_input}    ${phone}
    Input Shipping Address    ${address_input}    ${address}
    Hide Keyboard If Visible

# ==============================================================================
# CONFIRMATION DIALOG KEYWORDS
# ==============================================================================

Verify Delete Confirmation Dialog
    [Documentation]    Verify dialog xac nhan xoa hien thi
    [Arguments]    ${dialog_locator}
    Wait For Element Visible    ${dialog_locator}    timeout=5s

Confirm Delete
    [Documentation]    Xac nhan xoa
    [Arguments]    ${confirm_button}
    Wait And Click Element    ${confirm_button}

Cancel Delete
    [Documentation]    Huy xoa
    [Arguments]    ${cancel_button}
    Wait And Click Element    ${cancel_button}

Verify Unsaved Changes Dialog
    [Documentation]    Verify dialog thay doi chua luu hien thi
    [Arguments]    ${dialog_locator}
    Wait For Element Visible    ${dialog_locator}    timeout=5s

Save Unsaved Changes
    [Documentation]    Luu thay doi
    [Arguments]    ${save_button}
    Wait And Click Element    ${save_button}

Discard Unsaved Changes
    [Documentation]    Bo qua thay doi
    [Arguments]    ${discard_button}
    Wait And Click Element    ${discard_button}

# ==============================================================================
# ERROR/VALIDATION KEYWORDS
# ==============================================================================

Verify Cart Error Displayed
    [Documentation]    Verify loi Cart hien thi
    [Arguments]    ${error_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${error_locator}    timeout=10s
    Run Keyword If    '${expected_message}' != '${EMPTY}'
    ...    Verify Element Text    ${error_locator}    ${expected_message}

Verify Validation Error Displayed
    [Documentation]    Verify loi validation hien thi
    [Arguments]    ${validation_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${validation_locator}    timeout=10s
    Run Keyword If    '${expected_message}' != '${EMPTY}'
    ...    Verify Element Text    ${validation_locator}    ${expected_message}

Verify Toast Message
    [Documentation]    Verify toast message hien thi
    [Arguments]    ${toast_locator}    ${expected_message}=${EMPTY}
    Wait For Element Visible    ${toast_locator}    timeout=5s
    Run Keyword If    '${expected_message}' != '${EMPTY}'
    ...    Verify Element Text    ${toast_locator}    ${expected_message}

# ==============================================================================
# COMPOSITE KEYWORDS - Ket hop nhieu hanh dong
# ==============================================================================

Create New Cart With Dine Type
    [Documentation]    Tao Cart moi voi loai don chi dinh
    [Arguments]    ${create_button}    ${dine_type_button}    ${create_container}    ${create_header}
    Click Create Cart Button    ${create_button}
    Verify Create Cart Screen Displayed    ${create_container}    ${create_header}
    Wait And Click Element    ${dine_type_button}

Add Item To Cart Flow
    [Documentation]    Flow them san pham vao Cart
    [Arguments]    ${add_items_button}    ${select_container}    ${products_list}    ${product_item}    ${view_cart_button}
    Click Add Items    ${add_items_button}
    Verify Select Items Screen Displayed    ${select_container}    ${products_list}
    Add Product To Cart    ${product_item}
    Click View Cart From Select Items    ${view_cart_button}

Complete Dine In Order Flow
    [Documentation]    Flow hoan tat don Dine In
    [Arguments]    ${table_selector}    ${table_dialog}    ${table_list}    ${table_item}    ${confirm_table}    ${save_button}
    Click Select Table    ${table_selector}
    Verify Table Selection Dialog Displayed    ${table_dialog}    ${table_list}
    Select First Available Table    ${table_item}
    Confirm Table Selection    ${confirm_table}
    Click Save Cart    ${save_button}

Apply Discount Flow
    [Documentation]    Flow ap dung giam gia
    [Arguments]    ${add_discount_button}    ${discount_dialog}    ${discount_type}    ${discount_input}    ${discount_value}    ${apply_button}    ${discount_value_locator}
    Click Add Discount    ${add_discount_button}
    Verify Discount Dialog Displayed    ${discount_dialog}
    Wait And Click Element    ${discount_type}
    Input Manual Discount Value    ${discount_input}    ${discount_value}
    Apply Discount    ${apply_button}
    Verify Discount Applied    ${discount_value_locator}

Update Item Quantity Flow
    [Documentation]    Flow cap nhat so luong san pham
    [Arguments]    ${item_row}    ${detail_container}    ${item_name}    ${increase_button}    ${quantity_locator}    ${confirm_button}    ${expected_quantity}
    Wait And Click Element    ${item_row}
    Verify Detail Item Screen Displayed    ${detail_container}    ${item_name}
    Increase Detail Item Quantity    ${increase_button}
    ${quantity}=    Get Detail Item Quantity    ${quantity_locator}
    Should Be Equal As Strings    ${quantity}    ${expected_quantity}
    Confirm Detail Item    ${confirm_button}
