# Quy Trình Regression Test

## 1. Tổng Quan

### Regression Test là gì?
- Test **toàn diện** để verify không có bug mới
- Chạy **đầy đủ** các chức năng
- Thực hiện **trước release** hoặc sau thay đổi lớn
- Thời gian: 1-4 giờ

### Mục đích
- Đảm bảo code mới không break code cũ
- Cover tất cả các features
- Verify cả positive và negative cases
- Đảm bảo chất lượng trước release

---

## 2. Tiêu Chí Test Cases

### Regression Test bao gồm:

| Category | Coverage |
|----------|----------|
| Smoke tests | 100% (chạy lại) |
| Feature tests | 100% các features |
| Positive tests | Happy paths |
| Negative tests | Error handling |
| Boundary tests | Edge cases |
| Integration tests | Các flows liên kết |

### Phân loại Priority:

| Priority | Mô tả | Bắt buộc? |
|----------|-------|-----------|
| P0 | Critical - Core features | Bắt buộc |
| P1 | High - Important features | Bắt buộc |
| P2 | Medium - Secondary features | Nên chạy |
| P3 | Low - Nice to have | Tùy chọn |

---

## 3. Test Coverage Matrix

### Module: Authentication
```
[ ] Login
    [ ] Login thành công (P0)
    [ ] Login với email sai (P1)
    [ ] Login với password sai (P1)
    [ ] Login với email trống (P2)
    [ ] Login với password trống (P2)
    [ ] Login với account bị khóa (P2)
    [ ] Forgot password flow (P1)
    [ ] Remember me (P2)

[ ] Logout
    [ ] Logout thành công (P0)
    [ ] Session timeout (P2)

[ ] Registration
    [ ] Đăng ký thành công (P1)
    [ ] Validation các trường (P2)
    [ ] Email đã tồn tại (P2)
```

### Module: Home
```
[ ] Home Page
    [ ] Load data thành công (P0)
    [ ] Pull to refresh (P1)
    [ ] Search functionality (P1)
    [ ] Filter/Sort (P2)
    [ ] Empty state (P2)
    [ ] Error state (P2)
```

### Module: Product/Service
```
[ ] Product List
    [ ] Hiển thị danh sách (P0)
    [ ] Scroll và load more (P1)
    [ ] Search products (P1)
    [ ] Filter by category (P2)

[ ] Product Detail
    [ ] Hiển thị thông tin (P0)
    [ ] Add to cart (P0)
    [ ] Share product (P3)
```

### Module: Cart/Checkout
```
[ ] Cart
    [ ] Add item (P0)
    [ ] Remove item (P1)
    [ ] Update quantity (P1)
    [ ] Empty cart (P2)

[ ] Checkout
    [ ] Checkout flow (P0)
    [ ] Payment methods (P1)
    [ ] Apply coupon (P2)
```

---

## 4. Cấu Trúc Test Files

```
tests/
├── android/
│   ├── smoke/
│   │   └── android_smoke_tests.robot
│   ├── login/
│   │   └── android_login_tests.robot
│   ├── home/
│   │   └── android_home_tests.robot
│   ├── product/
│   │   └── android_product_tests.robot
│   └── checkout/
│       └── android_checkout_tests.robot
└── ios/
    └── (tương tự)
```

### Template Regression Test File:

```robot
*** Settings ***
Documentation     Regression Test - Login Module
Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite
Test Setup        Setup Test
Test Teardown     Teardown Test

Resource          ../common/test_setup.robot
Resource          ../../pages/android/android_login_page.robot

Force Tags        android    login    regression
Default Tags      P1

*** Test Cases ***
# ============================================
# POSITIVE TESTS
# ============================================
TC_LOGIN_001 - Login Thanh Cong
    [Tags]    P0    positive    smoke
    ...

TC_LOGIN_002 - Login Voi Remember Me
    [Tags]    P2    positive
    ...

# ============================================
# NEGATIVE TESTS
# ============================================
TC_LOGIN_003 - Login Voi Email Sai
    [Tags]    P1    negative
    ...

TC_LOGIN_004 - Login Voi Password Sai
    [Tags]    P1    negative
    ...

# ============================================
# VALIDATION TESTS
# ============================================
TC_LOGIN_005 - Email Format Validation
    [Tags]    P2    validation
    ...

# ============================================
# BOUNDARY TESTS
# ============================================
TC_LOGIN_006 - Password Min Length
    [Tags]    P2    boundary
    ...
```

---

## 5. Commands Chạy Regression

```bash
# Chạy full regression Android
make test-android-regression

# Chạy full regression iOS
make test-ios-regression

# Chạy regression cả 2 platforms
make test-regression

# Chạy theo priority
robot --include P0 tests/android/
robot --include P0ORp1 tests/android/

# Chạy theo module
robot --include login tests/android/
robot --include loginANDpositive tests/android/

# Chạy song song (nhanh hơn)
make test-android-parallel
```

---

## 6. Quy Trình Thực Hiện

### Phase 1: Chuẩn bị (15 phút)

```bash
# 1. Verify smoke test đã pass
make test-android-smoke

# 2. Check môi trường
make list-android-devices
make start-appium

# 3. Reset test data nếu cần
# (clear cache, reset database...)
```

### Phase 2: Chạy Regression (2-4 giờ)

```bash
# Option 1: Chạy tuần tự
make test-android-regression

# Option 2: Chạy song song (nhanh hơn)
make test-android-parallel THREADS=4

# Option 3: Chạy theo priority
robot --include P0ORP1 --outputdir reports/regression tests/android/
```

### Phase 3: Analyze Results

```bash
# Mở report
make open-report

# Xem failed tests
grep -l "FAIL" reports/regression/*.xml
```

### Phase 4: Handle Failures

| Loại Failure | Action |
|--------------|--------|
| Bug thật | Tạo bug ticket |
| Flaky test | Re-run, fix test |
| Environment | Fix env, re-run |
| Test data | Reset data, re-run |

### Phase 5: Report

```markdown
## Regression Test Report

**Sprint:** Sprint 23
**Date:** 2024-XX-XX
**Version:** v1.2.3

### Summary
| Metric | Value |
|--------|-------|
| Total Tests | 150 |
| Passed | 145 |
| Failed | 3 |
| Skipped | 2 |
| Pass Rate | 96.7% |
| Duration | 2h 30m |

### Failed Tests
| ID | Name | Priority | Root Cause |
|----|------|----------|------------|
| TC_XXX | Name | P1 | Bug #123 |

### New Bugs Found
| Bug ID | Summary | Severity |
|--------|---------|----------|
| BUG-123 | Login fails... | High |

### Decision
- [ ] Release Go
- [ ] Release Block - Cần fix bugs
```

---

## 7. Timeline

### Trước Release:

| Day | Activity |
|-----|----------|
| D-3 | Code freeze, start regression |
| D-2 | Complete regression, report bugs |
| D-1 | Bug fixes, re-test failed cases |
| D-0 | Final check, go/no-go decision |

### Regular Sprint:

| When | Test Type |
|------|-----------|
| Daily | Smoke test |
| Mid-sprint | Partial regression |
| End sprint | Full regression |

---

## 8. Parallel Execution

### Setup cho chạy song song:

```bash
# Install pabot
pip install robotframework-pabot

# Chạy với 4 processes
pabot --processes 4 tests/android/

# Hoặc dùng make
make test-android-parallel THREADS=4
```

### Lưu ý:
- Tests phải **independent** (không phụ thuộc nhau)
- Cần nhiều devices/emulators
- Database có thể conflict → dùng test data riêng

---

## 9. Best Practices

### DO:
- ✅ Chạy smoke trước regression
- ✅ Phân loại theo priority
- ✅ Chạy song song khi có thể
- ✅ Re-run failed tests trước khi báo bug
- ✅ Document root cause của failures

### DON'T:
- ❌ Skip smoke test
- ❌ Chạy regression trên unstable build
- ❌ Ignore flaky tests
- ❌ Report bug không có evidence
- ❌ Chạy lại toàn bộ nếu chỉ 1 test fail

---

## 10. Regression Test Checklist

### Pre-Regression:
```
[ ] Smoke test passed
[ ] Test environment ready
[ ] Test data prepared
[ ] Appium server running
[ ] Devices/Emulators ready
```

### During Regression:
```
[ ] Monitor test progress
[ ] Note any flaky tests
[ ] Capture logs for failures
[ ] Don't interrupt running tests
```

### Post-Regression:
```
[ ] Review all failures
[ ] Re-run flaky tests
[ ] Create bug tickets
[ ] Update test report
[ ] Communicate results
```
