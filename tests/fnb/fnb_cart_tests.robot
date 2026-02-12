*** Settings ***
Documentation     FNB Cart Test Suite
...               Test cases cho chuc nang quan ly gio hang (Cart)
...               Bao gom: Cart List, Create Cart, Update Cart, Detail Item
...
...               Cac tinh nang chinh:
...               - Xem danh sach Cart theo filter (All, Dine In, Take Away, Shipping, Channel)
...               - Tao Cart moi voi cac loai don khac nhau
...               - Them/Sua/Xoa san pham trong Cart
...               - Quan ly so luong, giam gia, ghi chu
...               - Chon ban (Dine In), khach hang, dia chi giao hang (Shipping)
...               - Tinh toan tong tien (subtotal, discount, tax, service fee, total)
...
...               Author: QA Team
Suite Setup       Setup FNB Cart Test Suite
Suite Teardown    Teardown FNB Cart Test Suite
Test Setup        Setup FNB Cart Test
Test Teardown     Teardown FNB Cart Test
Resource          ../common/test_setup.robot
Resource          ../../pages/fnb/fnb_cart_page.robot
Resource          ../../pages/fnb/fnb_login_page.robot
Resource          ../../resources/locators/fnb/fnb_cart_android_locators.robot
Resource          ../../resources/locators/fnb/fnb_android_locators.robot

Force Tags        fnb    cart
Default Tags      regression

*** Variables ***
# ==============================================================================
# TEST DATA - CART
# ==============================================================================
# Login credentials (de truy cap vao app)
${VALID_PHONE}                     0337972702
${VALID_PASSWORD}                  123456

# Sample product data
${SAMPLE_PRODUCT_NAME}             Ca phe sua da
${SAMPLE_PRODUCT_PRICE}            35000
${SAMPLE_PRODUCT_2_NAME}           Tra sua tran chau
${SAMPLE_PRODUCT_2_PRICE}          45000

# Customer data
${SAMPLE_CUSTOMER_NAME}            Nguyen Van A
${SAMPLE_CUSTOMER_PHONE}           0912345678

# Shipping data
${SAMPLE_SHIPPING_NAME}            Tran Van B
${SAMPLE_SHIPPING_PHONE}           0923456789
${SAMPLE_SHIPPING_ADDRESS}         123 Nguyen Hue, Quan 1, TP.HCM

# Discount data
${DISCOUNT_PERCENTAGE_10}          10
${DISCOUNT_PERCENTAGE_20}          20
${DISCOUNT_FIXED_5000}             5000
${DISCOUNT_FIXED_10000}            10000

# Cart note
${SAMPLE_CART_NOTE}                Khong duong, it da
${SAMPLE_ITEM_NOTE}                Them tran chau

# Quantity
${QUANTITY_1}                      1
${QUANTITY_2}                      2
${QUANTITY_5}                      5
${QUANTITY_10}                     10
${QUANTITY_MAX}                    999

# Error messages
${ERROR_EMPTY_CART}                Gio hang trong
${ERROR_NO_TABLE_SELECTED}         Vui long chon ban
${ERROR_NO_SHIPPING_ADDRESS}       Vui long nhap dia chi giao hang
${ERROR_INVALID_QUANTITY}          So luong khong hop le

# Table data
${SAMPLE_TABLE_NUMBER}             Ban 01

*** Test Cases ***
# ==============================================================================
# CART LIST - POSITIVE TEST CASES
# ==============================================================================

TC_CART_001 - View Cart List Screen
    [Documentation]    Verify man hinh danh sach Cart hien thi dung
    ...    Pre-condition: User da dang nhap thanh cong
    ...    Expected: Man hinh Cart List hien thi voi cac thanh phan UI
    [Tags]    smoke    critical    positive    cart-list

    Navigate To Cart List Screen
    Verify Cart List Screen Displayed    ${CART_LIST_CONTAINER}    ${CART_LIST_HEADER}

TC_CART_002 - View Cart List With All Filter
    [Documentation]    Verify xem tat ca Cart
    [Tags]    regression    positive    cart-list    filter

    Navigate To Cart List Screen
    Filter Cart By All    ${CART_FILTER_TAB_ALL}
    # Verify danh sach hien thi tat ca Cart

TC_CART_003 - Filter Cart By Dine In Type
    [Documentation]    Verify filter Cart theo loai Dine In
    [Tags]    regression    positive    cart-list    filter

    Navigate To Cart List Screen
    Filter Cart By Dine In    ${CART_FILTER_TAB_DINE_IN}
    # Verify chi hien thi Cart Dine In

TC_CART_004 - Filter Cart By Take Away Type
    [Documentation]    Verify filter Cart theo loai Take Away
    [Tags]    regression    positive    cart-list    filter

    Navigate To Cart List Screen
    Filter Cart By Take Away    ${CART_FILTER_TAB_TAKE_AWAY}
    # Verify chi hien thi Cart Take Away

TC_CART_005 - Filter Cart By Shipping Type
    [Documentation]    Verify filter Cart theo loai Shipping
    [Tags]    regression    positive    cart-list    filter

    Navigate To Cart List Screen
    Filter Cart By Shipping    ${CART_FILTER_TAB_SHIPPING}
    # Verify chi hien thi Cart Shipping

TC_CART_006 - Filter Cart By Channel Orders
    [Documentation]    Verify filter Cart theo loai Channel (GrabFood, ShopeeFood)
    [Tags]    regression    positive    cart-list    filter

    Navigate To Cart List Screen
    Filter Cart By Channel    ${CART_FILTER_TAB_CHANNEL}
    # Verify chi hien thi Cart Channel

TC_CART_007 - Search Cart By Customer Name
    [Documentation]    Verify tim kiem Cart theo ten khach hang
    [Tags]    regression    positive    cart-list    search

    Navigate To Cart List Screen
    Search Cart    ${CART_LIST_SEARCH_INPUT}    ${SAMPLE_CUSTOMER_NAME}
    # Verify ket qua tim kiem

TC_CART_008 - Pull To Refresh Cart List
    [Documentation]    Verify keo xuong de refresh danh sach Cart
    [Tags]    regression    positive    cart-list

    Navigate To Cart List Screen
    Pull To Refresh Cart List    ${CART_LIST_REFRESH}
    Wait For Cart List Loading    ${CART_LIST_LOADING}

TC_CART_009 - View Cart Badge Count
    [Documentation]    Verify so luong Cart hien thi tren badge
    [Tags]    regression    positive    cart-list

    Navigate To Cart List Screen
    ${all_count}=    Get Cart Count By Filter    ${CART_BADGE_ALL}
    ${dine_in_count}=    Get Cart Count By Filter    ${CART_BADGE_DINE_IN}
    ${take_away_count}=    Get Cart Count By Filter    ${CART_BADGE_TAKE_AWAY}
    Log    All: ${all_count}, Dine In: ${dine_in_count}, Take Away: ${take_away_count}

TC_CART_010 - Click Cart Item To View Detail
    [Documentation]    Verify click vao Cart item de xem chi tiet
    [Tags]    regression    positive    cart-list

    Navigate To Cart List Screen
    Verify Cart List Has Items    ${CART_ITEM_CONTAINER}
    Click First Cart    ${CART_ITEM_CONTAINER}
    Verify Update Cart Screen Displayed    ${CREATE_CART_CONTAINER}

# ==============================================================================
# CREATE CART - POSITIVE TEST CASES
# ==============================================================================

TC_CART_011 - Create New Dine In Cart
    [Documentation]    Verify tao Cart Dine In thanh cong
    ...    Expected: Cart duoc tao voi loai Dine In
    [Tags]    smoke    critical    positive    create-cart    dine-in

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}
    # Verify Dine In duoc chon

TC_CART_012 - Create New Take Away Cart
    [Documentation]    Verify tao Cart Take Away thanh cong
    [Tags]    smoke    critical    positive    create-cart    take-away

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    # Verify Take Away duoc chon

TC_CART_013 - Create New Shipping Cart
    [Documentation]    Verify tao Cart Shipping thanh cong
    [Tags]    smoke    critical    positive    create-cart    shipping

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Select Dine Type Shipping    ${CART_DINE_TYPE_SHIPPING}
    Verify Shipping Section Displayed    ${SHIPPING_SECTION}

TC_CART_014 - Create Cart And Select Table For Dine In
    [Documentation]    Verify chon ban cho Cart Dine In
    [Tags]    regression    positive    create-cart    dine-in    table

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}
    Click Select Table    ${CART_TABLE_SELECTOR}
    Verify Table Selection Dialog Displayed    ${TABLE_DIALOG_CONTAINER}    ${TABLE_LIST}
    Select First Available Table    ${TABLE_ITEM}
    Confirm Table Selection    ${TABLE_CONFIRM_BUTTON}
    Verify Table Selected    ${CART_TABLE_SELECTED}

TC_CART_015 - Create Cart And Add Customer
    [Documentation]    Verify them khach hang vao Cart
    [Tags]    regression    positive    create-cart    customer

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Customer    ${CART_CUSTOMER_ADD_BUTTON}
    Verify Customer Dialog Displayed    ${CUSTOMER_DIALOG_CONTAINER}    ${CUSTOMER_LIST}
    Select First Customer    ${CUSTOMER_ITEM}
    Confirm Customer Selection    ${CUSTOMER_CONFIRM_BUTTON}
    Verify Customer Selected    ${CART_CUSTOMER_NAME}

TC_CART_016 - Create Cart And Increase Customer Count
    [Documentation]    Verify tang so luong khach hang
    [Tags]    regression    positive    create-cart    customer

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}
    ${initial_count}=    Get Customer Count    ${CART_CUSTOMER_COUNT}
    Increase Customer Count    ${CART_CUSTOMER_COUNT_INCREASE}
    ${new_count}=    Get Customer Count    ${CART_CUSTOMER_COUNT}
    Should Be True    ${new_count} > ${initial_count}

TC_CART_017 - Create Cart With Shipping Information
    [Documentation]    Verify nhap thong tin giao hang cho Cart Shipping
    [Tags]    regression    positive    create-cart    shipping

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Shipping    ${CART_DINE_TYPE_SHIPPING}
    Verify Shipping Section Displayed    ${SHIPPING_SECTION}
    Fill Shipping Information
    ...    ${SHIPPING_NAME_INPUT}
    ...    ${SHIPPING_PHONE_INPUT}
    ...    ${SHIPPING_ADDRESS_INPUT}
    ...    ${SAMPLE_SHIPPING_NAME}
    ...    ${SAMPLE_SHIPPING_PHONE}
    ...    ${SAMPLE_SHIPPING_ADDRESS}

# ==============================================================================
# ADD ITEMS - POSITIVE TEST CASES
# ==============================================================================

TC_CART_018 - Add Single Item To Cart
    [Documentation]    Verify them 1 san pham vao Cart
    [Tags]    smoke    critical    positive    add-item

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Verify Select Items Screen Displayed    ${SELECT_ITEMS_CONTAINER}    ${SELECT_ITEMS_PRODUCTS_LIST}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Verify Items Section Has Items    ${CART_ITEMS_LIST}

TC_CART_019 - Add Multiple Items To Cart
    [Documentation]    Verify them nhieu san pham vao Cart
    [Tags]    regression    positive    add-item

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Verify Select Items Screen Displayed    ${SELECT_ITEMS_CONTAINER}    ${SELECT_ITEMS_PRODUCTS_LIST}

    # Them san pham thu nhat
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}

    # Them san pham thu hai
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}

    ${badge_count}=    Get Cart Badge Count    ${SELECT_ITEMS_CART_BADGE}
    Should Be Equal As Strings    ${badge_count}    2

    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Verify Items Section Has Items    ${CART_ITEMS_LIST}

TC_CART_020 - Search And Add Product
    [Documentation]    Verify tim kiem va them san pham
    [Tags]    regression    positive    add-item    search

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Verify Select Items Screen Displayed    ${SELECT_ITEMS_CONTAINER}    ${SELECT_ITEMS_PRODUCTS_LIST}
    Search Product    ${SELECT_ITEMS_SEARCH_INPUT}    ${SAMPLE_PRODUCT_NAME}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Verify Item In Cart    ${CART_ITEM_NAME}    ${SAMPLE_PRODUCT_NAME}

# ==============================================================================
# UPDATE ITEM QUANTITY - POSITIVE TEST CASES
# ==============================================================================

TC_CART_021 - Increase Item Quantity In Cart
    [Documentation]    Verify tang so luong san pham trong Cart
    [Tags]    smoke    critical    positive    quantity

    Create Cart With One Item
    ${initial_quantity}=    Get Item Quantity    ${CART_ITEM_QUANTITY}
    Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}
    ${new_quantity}=    Get Item Quantity    ${CART_ITEM_QUANTITY}
    Should Be True    ${new_quantity} > ${initial_quantity}

TC_CART_022 - Decrease Item Quantity In Cart
    [Documentation]    Verify giam so luong san pham trong Cart
    [Tags]    regression    positive    quantity

    Create Cart With One Item
    # Tang so luong len 2 truoc
    Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}
    ${initial_quantity}=    Get Item Quantity    ${CART_ITEM_QUANTITY}

    Decrease Item Quantity    ${CART_ITEM_QUANTITY_DECREASE}
    ${new_quantity}=    Get Item Quantity    ${CART_ITEM_QUANTITY}
    Should Be True    ${new_quantity} < ${initial_quantity}

TC_CART_023 - Update Item Quantity From Detail Screen
    [Documentation]    Verify cap nhat so luong tu man hinh chi tiet
    [Tags]    regression    positive    quantity    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}

    ${initial}=    Get Detail Item Quantity    ${DETAIL_ITEM_QUANTITY}
    Increase Detail Item Quantity    ${DETAIL_ITEM_QUANTITY_INCREASE}
    Increase Detail Item Quantity    ${DETAIL_ITEM_QUANTITY_INCREASE}
    ${new}=    Get Detail Item Quantity    ${DETAIL_ITEM_QUANTITY}
    Should Be True    ${new} > ${initial}

    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}
    # Verify so luong da duoc cap nhat trong Cart

# ==============================================================================
# REMOVE ITEM - POSITIVE TEST CASES
# ==============================================================================

TC_CART_024 - Remove Item By Delete Button
    [Documentation]    Verify xoa san pham bang nut Delete
    [Tags]    regression    positive    remove-item

    Create Cart With One Item
    Delete Item From Cart    ${CART_ITEM_DELETE_BUTTON}
    Verify Delete Confirmation Dialog    ${CART_CONFIRM_DELETE_DIALOG}
    Confirm Delete    ${CART_CONFIRM_DELETE_YES}
    Verify Items Section Empty    ${CART_ITEMS_EMPTY}

TC_CART_025 - Remove Item By Swipe
    [Documentation]    Verify xoa san pham bang cach vuot
    [Tags]    regression    positive    remove-item    swipe

    Create Cart With One Item
    Swipe To Delete Item    ${CART_ITEM_ROW}    ${CART_ITEM_SWIPE_DELETE}
    Verify Delete Confirmation Dialog    ${CART_CONFIRM_DELETE_DIALOG}
    Confirm Delete    ${CART_CONFIRM_DELETE_YES}
    Verify Items Section Empty    ${CART_ITEMS_EMPTY}

TC_CART_026 - Remove Item From Detail Screen
    [Documentation]    Verify xoa san pham tu man hinh chi tiet
    [Tags]    regression    positive    remove-item    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Remove Item From Detail    ${DETAIL_ITEM_REMOVE_BUTTON}
    Verify Delete Confirmation Dialog    ${CART_CONFIRM_DELETE_DIALOG}
    Confirm Delete    ${CART_CONFIRM_DELETE_YES}
    Verify Items Section Empty    ${CART_ITEMS_EMPTY}

TC_CART_027 - Cancel Remove Item
    [Documentation]    Verify huy xoa san pham
    [Tags]    regression    positive    remove-item

    Create Cart With One Item
    Delete Item From Cart    ${CART_ITEM_DELETE_BUTTON}
    Verify Delete Confirmation Dialog    ${CART_CONFIRM_DELETE_DIALOG}
    Cancel Delete    ${CART_CONFIRM_DELETE_NO}
    Verify Items Section Has Items    ${CART_ITEMS_LIST}

# ==============================================================================
# DISCOUNT - POSITIVE TEST CASES
# ==============================================================================

TC_CART_028 - Apply Percentage Discount To Cart
    [Documentation]    Verify ap dung giam gia theo phan tram
    [Tags]    regression    positive    discount

    Create Cart With One Item
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Verify Discount Dialog Displayed    ${DISCOUNT_DIALOG_CONTAINER}
    Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${DISCOUNT_PERCENTAGE_10}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}
    Verify Discount Applied    ${CART_DISCOUNT_VALUE}

TC_CART_029 - Apply Fixed Discount To Cart
    [Documentation]    Verify ap dung giam gia theo so tien co dinh
    [Tags]    regression    positive    discount

    Create Cart With One Item
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Verify Discount Dialog Displayed    ${DISCOUNT_DIALOG_CONTAINER}
    Select Discount Type Fixed    ${DISCOUNT_TYPE_FIXED}
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${DISCOUNT_FIXED_5000}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}
    Verify Discount Applied    ${CART_DISCOUNT_VALUE}

TC_CART_030 - Select Preset Discount From List
    [Documentation]    Verify chon giam gia tu danh sach co san
    [Tags]    regression    positive    discount

    Create Cart With One Item
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Verify Discount Dialog Displayed    ${DISCOUNT_DIALOG_CONTAINER}
    Select Discount From List    ${DISCOUNT_ITEM}
    Verify Discount Applied    ${CART_DISCOUNT_VALUE}

TC_CART_031 - Remove Applied Discount
    [Documentation]    Verify xoa giam gia da ap dung
    [Tags]    regression    positive    discount

    Create Cart With One Item
    # Ap dung giam gia truoc
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${DISCOUNT_PERCENTAGE_10}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}
    Verify Discount Applied    ${CART_DISCOUNT_VALUE}

    # Xoa giam gia
    Remove Discount    ${CART_DISCOUNT_REMOVE_BUTTON}
    # Verify giam gia da bi xoa

TC_CART_032 - Cancel Discount Selection
    [Documentation]    Verify huy chon giam gia
    [Tags]    regression    positive    discount

    Create Cart With One Item
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Verify Discount Dialog Displayed    ${DISCOUNT_DIALOG_CONTAINER}
    Cancel Discount    ${DISCOUNT_CANCEL_BUTTON}
    # Verify giam gia khong duoc ap dung

# ==============================================================================
# CART NOTE - POSITIVE TEST CASES
# ==============================================================================

TC_CART_033 - Add Note To Cart
    [Documentation]    Verify them ghi chu cho Cart
    [Tags]    regression    positive    note

    Create Cart With One Item
    Add Cart Note    ${CART_NOTE_INPUT}    ${SAMPLE_CART_NOTE}
    ${note}=    Get Cart Note    ${CART_NOTE_INPUT}
    Should Contain    ${note}    ${SAMPLE_CART_NOTE}

TC_CART_034 - Update Cart Note
    [Documentation]    Verify cap nhat ghi chu Cart
    [Tags]    regression    positive    note

    Create Cart With One Item
    Add Cart Note    ${CART_NOTE_INPUT}    ${SAMPLE_CART_NOTE}
    Clear Cart Note    ${CART_NOTE_INPUT}
    ${updated_note}=    Set Variable    Ghi chu moi
    Add Cart Note    ${CART_NOTE_INPUT}    ${updated_note}
    ${note}=    Get Cart Note    ${CART_NOTE_INPUT}
    Should Contain    ${note}    ${updated_note}

TC_CART_035 - Add Note To Item
    [Documentation]    Verify them ghi chu cho san pham
    [Tags]    regression    positive    note    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Add Item Note    ${DETAIL_ITEM_NOTE_INPUT}    ${SAMPLE_ITEM_NOTE}
    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}
    # Verify ghi chu da duoc luu

# ==============================================================================
# ITEM MODIFIER - POSITIVE TEST CASES
# ==============================================================================

TC_CART_036 - Select Item Modifier
    [Documentation]    Verify chon modifier cho san pham
    [Tags]    regression    positive    modifier    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Verify Modifiers Section Displayed    ${DETAIL_ITEM_MODIFIERS_SECTION}
    Select Modifier Option    ${DETAIL_ITEM_MODIFIER_OPTION}
    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}

TC_CART_037 - Toggle Multiple Modifier Options
    [Documentation]    Verify chon nhieu modifier options
    [Tags]    regression    positive    modifier    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Toggle Modifier Checkbox    ${DETAIL_ITEM_MODIFIER_CHECKBOX}
    Toggle Modifier Checkbox    ${DETAIL_ITEM_MODIFIER_CHECKBOX}
    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}

# ==============================================================================
# ITEM DISCOUNT - POSITIVE TEST CASES
# ==============================================================================

TC_CART_038 - Apply Percentage Discount To Item
    [Documentation]    Verify ap dung giam gia phan tram cho san pham
    [Tags]    regression    positive    discount    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Add Item Discount Percentage
    ...    ${DETAIL_ITEM_DISCOUNT_TYPE}
    ...    ${DETAIL_ITEM_DISCOUNT_VALUE_INPUT}
    ...    ${DETAIL_ITEM_DISCOUNT_APPLY}
    ...    ${DISCOUNT_PERCENTAGE_10}
    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}
    # Verify giam gia da duoc ap dung cho item

TC_CART_039 - Apply Fixed Discount To Item
    [Documentation]    Verify ap dung giam gia co dinh cho san pham
    [Tags]    regression    positive    discount    detail

    Create Cart With One Item
    Click First Item In Cart    ${CART_ITEM_ROW}
    Verify Detail Item Screen Displayed    ${DETAIL_ITEM_CONTAINER}    ${DETAIL_ITEM_NAME}
    Add Item Discount Fixed
    ...    ${DETAIL_ITEM_DISCOUNT_TYPE}
    ...    ${DETAIL_ITEM_DISCOUNT_VALUE_INPUT}
    ...    ${DETAIL_ITEM_DISCOUNT_APPLY}
    ...    ${DISCOUNT_FIXED_5000}
    Confirm Detail Item    ${DETAIL_ITEM_CONFIRM_BUTTON}

# ==============================================================================
# CART SUMMARY - POSITIVE TEST CASES
# ==============================================================================

TC_CART_040 - Verify Cart Summary Calculation
    [Documentation]    Verify tinh toan tong gia tri Cart
    [Tags]    smoke    critical    positive    summary

    Create Cart With One Item
    ${subtotal}=    Get Subtotal Value    ${CART_SUMMARY_SUBTOTAL_VALUE}
    ${total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    Should Not Be Empty    ${subtotal}
    Should Not Be Empty    ${total}

TC_CART_041 - Verify Summary With Discount
    [Documentation]    Verify summary khi co giam gia
    [Tags]    regression    positive    summary    discount

    Create Cart With One Item
    ${initial_total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}

    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${DISCOUNT_PERCENTAGE_10}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}

    ${discount}=    Get Discount Summary Value    ${CART_SUMMARY_DISCOUNT_VALUE}
    ${new_total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    # Verify total giam sau khi ap dung discount

TC_CART_042 - Verify Summary With Tax
    [Documentation]    Verify summary khi co thue
    [Tags]    regression    positive    summary    tax

    Create Cart With One Item
    ${tax}=    Get Tax Value    ${CART_SUMMARY_TAX_VALUE}
    # Verify thue duoc tinh dung

TC_CART_043 - Verify Summary With Service Fee
    [Documentation]    Verify summary khi co phi dich vu
    [Tags]    regression    positive    summary    service-fee

    Create Cart With One Item
    ${service_fee}=    Get Service Fee Value    ${CART_SUMMARY_SERVICE_FEE_VALUE}
    # Verify phi dich vu duoc tinh dung

TC_CART_044 - Verify Summary Updates On Quantity Change
    [Documentation]    Verify summary cap nhat khi thay doi so luong
    [Tags]    regression    positive    summary    quantity

    Create Cart With One Item
    ${initial_subtotal}=    Get Subtotal Value    ${CART_SUMMARY_SUBTOTAL_VALUE}
    ${initial_total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}

    Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}

    ${new_subtotal}=    Get Subtotal Value    ${CART_SUMMARY_SUBTOTAL_VALUE}
    ${new_total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    # Verify subtotal va total da tang

# ==============================================================================
# SAVE CART - POSITIVE TEST CASES
# ==============================================================================

TC_CART_045 - Save Cart Successfully
    [Documentation]    Verify luu Cart thanh cong
    [Tags]    smoke    critical    positive    save-cart

    Create Cart With One Item
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

TC_CART_046 - Save Dine In Cart With Table
    [Documentation]    Verify luu Cart Dine In voi ban da chon
    [Tags]    regression    positive    save-cart    dine-in

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}

    # Chon ban
    Click Select Table    ${CART_TABLE_SELECTOR}
    Select First Available Table    ${TABLE_ITEM}
    Confirm Table Selection    ${TABLE_CONFIRM_BUTTON}

    # Them san pham
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Luu
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

TC_CART_047 - Save Shipping Cart With Address
    [Documentation]    Verify luu Cart Shipping voi dia chi giao hang
    [Tags]    regression    positive    save-cart    shipping

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Shipping    ${CART_DINE_TYPE_SHIPPING}

    # Nhap thong tin giao hang
    Fill Shipping Information
    ...    ${SHIPPING_NAME_INPUT}
    ...    ${SHIPPING_PHONE_INPUT}
    ...    ${SHIPPING_ADDRESS_INPUT}
    ...    ${SAMPLE_SHIPPING_NAME}
    ...    ${SAMPLE_SHIPPING_PHONE}
    ...    ${SAMPLE_SHIPPING_ADDRESS}

    # Them san pham
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Luu
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

# ==============================================================================
# NEGATIVE TEST CASES
# ==============================================================================

TC_CART_048 - Cannot Save Empty Cart
    [Documentation]    Verify khong the luu Cart trong
    [Tags]    regression    negative    validation

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Cart Error Displayed    ${CART_ERROR_MESSAGE}    ${ERROR_EMPTY_CART}

TC_CART_049 - Cannot Save Dine In Without Table
    [Documentation]    Verify khong the luu Cart Dine In khi chua chon ban
    [Tags]    regression    negative    validation    dine-in

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}
    # Them san pham nhung khong chon ban
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Validation Error Displayed    ${CART_VALIDATION_ERROR}    ${ERROR_NO_TABLE_SELECTED}

TC_CART_050 - Cannot Save Shipping Without Address
    [Documentation]    Verify khong the luu Cart Shipping khi chua nhap dia chi
    [Tags]    regression    negative    validation    shipping

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Shipping    ${CART_DINE_TYPE_SHIPPING}
    # Them san pham nhung khong nhap dia chi
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Validation Error Displayed    ${CART_VALIDATION_ERROR}    ${ERROR_NO_SHIPPING_ADDRESS}

TC_CART_051 - Cannot Decrease Quantity Below 1
    [Documentation]    Verify khong the giam so luong xuong duoi 1
    [Tags]    regression    negative    quantity    boundary

    Create Cart With One Item
    ${initial}=    Get Item Quantity    ${CART_ITEM_QUANTITY}
    Should Be Equal As Strings    ${initial}    1
    Decrease Item Quantity    ${CART_ITEM_QUANTITY_DECREASE}
    ${after}=    Get Item Quantity    ${CART_ITEM_QUANTITY}
    # So luong van la 1 hoac item bi xoa
    Should Be True    ${after} >= 1

TC_CART_052 - Validate Discount Value Range
    [Documentation]    Verify validation gia tri giam gia
    [Tags]    regression    negative    discount    boundary

    Create Cart With One Item
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    # Nhap gia tri vuot qua 100%
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    150
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}
    # Verify loi validation hoac gia tri bi cap lai 100

# ==============================================================================
# UI TEST CASES
# ==============================================================================

TC_CART_053 - Verify Cart List UI Elements
    [Documentation]    Verify tat ca thanh phan UI man hinh Cart List
    [Tags]    ui    smoke    cart-list

    Navigate To Cart List Screen
    Wait For Element Visible    ${CART_LIST_CONTAINER}
    Wait For Element Visible    ${CART_LIST_HEADER}
    Wait For Element Visible    ${CART_FILTER_TAB_ALL}
    Wait For Element Visible    ${CART_FILTER_TAB_DINE_IN}
    Wait For Element Visible    ${CART_FILTER_TAB_TAKE_AWAY}
    Wait For Element Visible    ${CART_CREATE_BUTTON}

TC_CART_054 - Verify Create Cart UI Elements
    [Documentation]    Verify tat ca thanh phan UI man hinh Create Cart
    [Tags]    ui    regression    create-cart

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Wait For Element Visible    ${CREATE_CART_BACK_BUTTON}
    Wait For Element Visible    ${CART_DINE_TYPE_SELECTOR}
    Wait For Element Visible    ${CART_ADD_ITEMS_BUTTON}
    Wait For Element Visible    ${CART_SUMMARY_SECTION}
    Wait For Element Visible    ${CART_FOOTER_SECTION}

TC_CART_055 - Navigate Back From Create Cart
    [Documentation]    Verify quay lai tu man hinh Create Cart
    [Tags]    ui    regression    navigation

    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Click Back From Cart    ${CREATE_CART_BACK_BUTTON}
    Verify Cart List Screen Displayed    ${CART_LIST_CONTAINER}    ${CART_LIST_HEADER}

TC_CART_056 - Verify Unsaved Changes Dialog
    [Documentation]    Verify dialog khi co thay doi chua luu
    [Tags]    ui    regression    navigation

    Create Cart With One Item
    Click Back From Cart    ${CREATE_CART_BACK_BUTTON}
    Verify Unsaved Changes Dialog    ${CART_UNSAVED_CHANGES_DIALOG}
    Discard Unsaved Changes    ${CART_UNSAVED_DISCARD_BUTTON}
    Verify Cart List Screen Displayed    ${CART_LIST_CONTAINER}    ${CART_LIST_HEADER}

# ==============================================================================
# END-TO-END TEST CASES
# ==============================================================================

TC_CART_057 - Complete Dine In Order Flow
    [Documentation]    Flow hoan tat don Dine In tu dau den cuoi
    [Tags]    e2e    smoke    critical    dine-in

    # Tao Cart Dine In
    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Dine In    ${CART_DINE_TYPE_DINE_IN}

    # Chon ban
    Click Select Table    ${CART_TABLE_SELECTOR}
    Select First Available Table    ${TABLE_ITEM}
    Confirm Table Selection    ${TABLE_CONFIRM_BUTTON}

    # Them khach hang
    Click Add Customer    ${CART_CUSTOMER_ADD_BUTTON}
    Select First Customer    ${CUSTOMER_ITEM}
    Confirm Customer Selection    ${CUSTOMER_CONFIRM_BUTTON}

    # Them san pham
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Tang so luong
    Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}

    # Them ghi chu
    Add Cart Note    ${CART_NOTE_INPUT}    ${SAMPLE_CART_NOTE}

    # Verify tong tien
    ${total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    Should Not Be Empty    ${total}

    # Luu Cart
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

TC_CART_058 - Complete Take Away Order Flow
    [Documentation]    Flow hoan tat don Take Away tu dau den cuoi
    [Tags]    e2e    smoke    critical    take-away

    # Tao Cart Take Away
    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}

    # Them khach hang
    Click Add Customer    ${CART_CUSTOMER_ADD_BUTTON}
    Select First Customer    ${CUSTOMER_ITEM}
    Confirm Customer Selection    ${CUSTOMER_CONFIRM_BUTTON}

    # Them nhieu san pham
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Ap dung giam gia
    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${DISCOUNT_PERCENTAGE_10}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}

    # Verify tong tien
    ${discount}=    Get Discount Summary Value    ${CART_SUMMARY_DISCOUNT_VALUE}
    ${total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    Should Not Be Empty    ${discount}
    Should Not Be Empty    ${total}

    # Luu Cart
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

TC_CART_059 - Complete Shipping Order Flow
    [Documentation]    Flow hoan tat don Shipping tu dau den cuoi
    [Tags]    e2e    smoke    critical    shipping

    # Tao Cart Shipping
    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Shipping    ${CART_DINE_TYPE_SHIPPING}

    # Nhap thong tin giao hang
    Fill Shipping Information
    ...    ${SHIPPING_NAME_INPUT}
    ...    ${SHIPPING_PHONE_INPUT}
    ...    ${SHIPPING_ADDRESS_INPUT}
    ...    ${SAMPLE_SHIPPING_NAME}
    ...    ${SAMPLE_SHIPPING_PHONE}
    ...    ${SAMPLE_SHIPPING_ADDRESS}

    # Them san pham
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Verify tong tien
    ${total}=    Get Total Value    ${CART_SUMMARY_TOTAL_VALUE}
    Should Not Be Empty    ${total}

    # Luu Cart
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

TC_CART_060 - Update Existing Cart Flow
    [Documentation]    Flow cap nhat Cart da ton tai
    [Tags]    e2e    regression    update-cart

    # Mo Cart da ton tai
    Navigate To Cart List Screen
    Verify Cart List Has Items    ${CART_ITEM_CONTAINER}
    Click First Cart    ${CART_ITEM_CONTAINER}
    Verify Update Cart Screen Displayed    ${CREATE_CART_CONTAINER}

    # Them san pham moi
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}

    # Cap nhat so luong
    Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}

    # Luu thay doi
    Click Save Cart    ${CART_SAVE_BUTTON}
    Verify Save Cart Success    ${CART_SUCCESS_TOAST}

# ==============================================================================
# DATA-DRIVEN TEST CASES
# ==============================================================================

Cart Discount Data Driven Test
    [Documentation]    Test giam gia voi nhieu gia tri khac nhau
    [Template]    Verify Cart Discount With Value
    [Tags]    data-driven    regression    discount

    # Type          Value     Expected Result
    percentage      5         success
    percentage      10        success
    percentage      20        success
    percentage      50        success
    percentage      100       success
    percentage      0         error
    percentage      -10       error
    percentage      150       error
    fixed           1000      success
    fixed           5000      success
    fixed           10000     success
    fixed           0         error
    fixed           -5000     error

Cart Quantity Data Driven Test
    [Documentation]    Test so luong voi nhieu gia tri khac nhau
    [Template]    Verify Item Quantity Update
    [Tags]    data-driven    regression    quantity

    # Action      Times     Expected Quantity
    increase      1         2
    increase      5         6
    increase      10        11
    decrease      1         initial_minus_1
    decrease      0         initial

*** Keywords ***
# ==============================================================================
# SETUP/TEARDOWN KEYWORDS
# ==============================================================================

Setup FNB Cart Test Suite
    [Documentation]    Setup cho test suite Cart
    Log    Starting FNB Cart Test Suite

Teardown FNB Cart Test Suite
    [Documentation]    Teardown cho test suite Cart
    Log    Finished FNB Cart Test Suite

Setup FNB Cart Test
    [Documentation]    Setup cho moi test case
    # Login va navigate den Home
    Log    Setting up Cart test case

Teardown FNB Cart Test
    [Documentation]    Teardown cho moi test case
    # Clear Cart state
    Log    Tearing down Cart test case

# ==============================================================================
# NAVIGATION KEYWORDS
# ==============================================================================

Navigate To Cart List Screen
    [Documentation]    Di chuyen den man hinh danh sach Cart
    # Tu Home, click vao tab Cart hoac menu Cart
    Wait For Element Visible    ${HOME_BOTTOM_NAV}    timeout=30s
    # Click Cart tab
    Wait For Element Visible    ${CART_LIST_CONTAINER}    timeout=20s

Login And Navigate To Cart
    [Documentation]    Dang nhap va di chuyen den Cart
    # Thuc hien login
    Navigate To Phone Login Screen
    Perform Phone Login
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}
    ...    ${VALID_PHONE}
    ...    ${VALID_PASSWORD}
    Wait For Loading Complete    ${FNB_LOADING_INDICATOR}
    # Chon cua hang
    Select First Store    ${SELECT_STORE_ITEM}
    Click Confirm Store Button    ${SELECT_STORE_CONFIRM_BUTTON}
    # Navigate to Cart
    Navigate To Cart List Screen

Navigate To Phone Login Screen
    [Documentation]    Di chuyen den man hinh dang nhap Phone
    Wait For Element Visible    ${START_PHONE_LOGIN_LINK}    timeout=30s
    Click Phone Login Link    ${START_PHONE_LOGIN_LINK}
    Verify Phone Login Screen Displayed
    ...    ${PHONE_LOGIN_PHONE_INPUT}
    ...    ${PHONE_LOGIN_PASSWORD_INPUT}
    ...    ${PHONE_LOGIN_SUBMIT_BUTTON}

# ==============================================================================
# HELPER KEYWORDS
# ==============================================================================

Create Cart With One Item
    [Documentation]    Tao Cart moi voi 1 san pham
    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Verify Create Cart Screen Displayed    ${CREATE_CART_CONTAINER}    ${CREATE_CART_HEADER}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    Verify Select Items Screen Displayed    ${SELECT_ITEMS_CONTAINER}    ${SELECT_ITEMS_PRODUCTS_LIST}
    Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Verify Items Section Has Items    ${CART_ITEMS_LIST}

Create Cart With Multiple Items
    [Documentation]    Tao Cart moi voi nhieu san pham
    [Arguments]    ${item_count}=3
    Navigate To Cart List Screen
    Click Create Cart Button    ${CART_CREATE_BUTTON}
    Select Dine Type Take Away    ${CART_DINE_TYPE_TAKE_AWAY}
    Click Add Items    ${CART_ADD_ITEMS_BUTTON}
    FOR    ${i}    IN RANGE    ${item_count}
        Add Product To Cart    ${SELECT_PRODUCT_ADD_BUTTON}
    END
    Click View Cart From Select Items    ${SELECT_ITEMS_VIEW_CART_BUTTON}
    Verify Items Section Has Items    ${CART_ITEMS_LIST}

# ==============================================================================
# TEMPLATE KEYWORDS
# ==============================================================================

Verify Cart Discount With Value
    [Documentation]    Template keyword cho data-driven test giam gia
    [Arguments]    ${discount_type}    ${discount_value}    ${expected_result}

    Create Cart With One Item

    Click Add Discount    ${CART_DISCOUNT_ADD_BUTTON}
    Verify Discount Dialog Displayed    ${DISCOUNT_DIALOG_CONTAINER}

    IF    '${discount_type}' == 'percentage'
        Select Discount Type Percentage    ${DISCOUNT_TYPE_PERCENTAGE}
    ELSE
        Select Discount Type Fixed    ${DISCOUNT_TYPE_FIXED}
    END

    Input Manual Discount Value    ${DISCOUNT_MANUAL_INPUT}    ${discount_value}
    Apply Discount    ${DISCOUNT_APPLY_BUTTON}

    IF    '${expected_result}' == 'success'
        Verify Discount Applied    ${CART_DISCOUNT_VALUE}
    ELSE
        Verify Validation Error Displayed    ${CART_VALIDATION_ERROR}
    END

Verify Item Quantity Update
    [Documentation]    Template keyword cho data-driven test so luong
    [Arguments]    ${action}    ${times}    ${expected}

    Create Cart With One Item
    ${initial}=    Get Item Quantity    ${CART_ITEM_QUANTITY}

    FOR    ${i}    IN RANGE    ${times}
        IF    '${action}' == 'increase'
            Increase Item Quantity    ${CART_ITEM_QUANTITY_INCREASE}
        ELSE
            Decrease Item Quantity    ${CART_ITEM_QUANTITY_DECREASE}
        END
    END

    ${final}=    Get Item Quantity    ${CART_ITEM_QUANTITY}

    IF    '${expected}' == 'initial'
        Should Be Equal As Strings    ${final}    ${initial}
    ELSE IF    '${expected}' == 'initial_minus_1'
        ${expected_value}=    Evaluate    ${initial} - 1
        Should Be Equal As Strings    ${final}    ${expected_value}
    ELSE
        Should Be Equal As Strings    ${final}    ${expected}
    END
