# Quy Trình Smoke Test

## 1. Tổng Quan

### Smoke Test là gì?
- Test **quan trọng nhất** để verify build có hoạt động cơ bản không
- Chạy **nhanh** (5-15 phút)
- Chạy **mỗi build** hoặc sau mỗi deployment
- Nếu fail → **block** các test khác

### Mục đích
- Verify app có mở được không
- Verify các chức năng **critical** hoạt động
- Phát hiện lỗi **nghiêm trọng** sớm
- Quyết định có nên test tiếp không

---

## 2. Tiêu Chí Chọn Test Cases

### PHẢI có trong Smoke Test:
| Tiêu chí | Ví dụ |
|----------|-------|
| App launch | App mở thành công |
| Login/Authentication | User đăng nhập được |
| Core business flow | Tạo order, thanh toán... |
| Navigation chính | Chuyển giữa các tab |
| API connectivity | Load data thành công |

### KHÔNG nên có:
- Edge cases
- Negative tests phức tạp
- UI/cosmetic tests
- Performance tests

---

## 3. Checklist Smoke Test

```
[ ] App Launch
    [ ] App mở không crash
    [ ] Splash screen hiển thị
    [ ] Chuyển đến màn hình chính

[ ] Authentication
    [ ] Login thành công với valid credentials
    [ ] Logout thành công

[ ] Core Features
    [ ] Feature 1 hoạt động cơ bản
    [ ] Feature 2 hoạt động cơ bản
    [ ] Feature 3 hoạt động cơ bản

[ ] Navigation
    [ ] Tab bar hoạt động
    [ ] Menu chính hoạt động
    [ ] Back button hoạt động

[ ] Data Loading
    [ ] Home page load data
    [ ] List hiển thị items
```

---

## 4. Cấu Trúc Test Files

```
tests/
├── android/
│   └── smoke/
│       └── android_smoke_tests.robot
└── ios/
    └── smoke/
        └── ios_smoke_tests.robot
```

### Template Smoke Test File:

```robot
*** Settings ***
Documentation     Smoke Test Suite - Chạy mỗi build
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test

Resource          ../common/test_setup.robot

# CHỈ tag smoke
Force Tags        smoke    critical
Default Tags      P0

*** Test Cases ***
SMOKE_001 - App Launch Successfully
    [Documentation]    Verify app mở thành công
    [Tags]    app-launch
    [Timeout]    60s
    Verify App Launched

SMOKE_002 - Login With Valid Credentials
    [Documentation]    Verify login cơ bản
    [Tags]    login
    Perform Login    ${VALID_EMAIL}    ${VALID_PASSWORD}
    Verify Home Page Displayed

SMOKE_003 - Core Feature Works
    [Documentation]    Verify feature chính hoạt động
    [Tags]    core
    # Test feature chính của app
    ...

SMOKE_004 - Navigation Works
    [Documentation]    Verify navigation cơ bản
    [Tags]    navigation
    Navigate To Tab    Home
    Navigate To Tab    Profile
    Navigate To Tab    Home
```

---

## 5. Commands Chạy Smoke Test

```bash
# Chạy smoke test Android
make test-android-smoke

# Chạy smoke test iOS
make test-ios-smoke

# Chạy smoke test cả 2 platforms
make test-smoke

# Custom command
robot --include smoke --outputdir reports/smoke tests/
```

---

## 6. Quy Trình Thực Hiện

### Step 1: Chuẩn bị
```bash
# 1. Pull code mới nhất
git pull

# 2. Start Appium
make start-appium

# 3. Verify device connected
make list-android-devices  # hoặc list-ios-simulators
```

### Step 2: Chạy test
```bash
# Chạy smoke tests
make test-android-smoke
```

### Step 3: Đánh giá kết quả

| Kết quả | Action |
|---------|--------|
| **100% PASS** | Tiếp tục regression test |
| **Có FAIL** | STOP - Report bug, fix trước khi test tiếp |

### Step 4: Report

```
Smoke Test Report
=================
Date: 2024-XX-XX
Build: v1.2.3
Platform: Android/iOS

Results:
- Total: 10
- Passed: 10
- Failed: 0

Status: PASS ✓ (Proceed to Regression)
```

---

## 7. Thời Gian Chạy

| Platform | Target Time | Max Time |
|----------|-------------|----------|
| Android | 5 phút | 15 phút |
| iOS | 5 phút | 15 phút |
| Cả hai | 10 phút | 20 phút |

**Nếu chạy quá lâu**: Review và optimize test cases

---

## 8. Khi Nào Chạy Smoke Test?

| Trigger | Priority |
|---------|----------|
| Sau mỗi build mới | Bắt buộc |
| Trước release | Bắt buộc |
| Sau deployment | Bắt buộc |
| Pull Request | Khuyến khích |
| Daily (CI/CD) | Khuyến khích |

---

## 9. Best Practices

### DO:
- ✅ Giữ số lượng test cases ít (10-20)
- ✅ Mỗi test chạy nhanh (< 1 phút)
- ✅ Test các critical paths
- ✅ Chạy trên cả Android và iOS
- ✅ Tự động hóa hoàn toàn

### DON'T:
- ❌ Thêm quá nhiều test cases
- ❌ Test edge cases
- ❌ Test UI details
- ❌ Phụ thuộc external services
- ❌ Có complex setup

---

## 10. Template Report

```markdown
# Smoke Test Report

**Project:** Mobile App
**Date:** YYYY-MM-DD HH:MM
**Build:** v1.2.3 (build 456)
**Tester:** Auto/Manual

## Environment
- Platform: Android 14 / iOS 18
- Device: Pixel 7 / iPhone 16 Pro
- Appium: 2.x

## Results Summary
| Status | Count |
|--------|-------|
| Passed | X |
| Failed | X |
| Skipped | X |
| **Total** | **X** |

## Failed Tests (if any)
| Test ID | Name | Error |
|---------|------|-------|
| SMOKE_XXX | Name | Error message |

## Decision
- [ ] PASS - Proceed to Regression
- [ ] FAIL - Block, fix required

## Notes
- Additional notes here
```
