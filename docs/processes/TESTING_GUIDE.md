# Hướng Dẫn Testing Tổng Hợp

## 1. Tổng Quan Các Loại Test

```
┌─────────────────────────────────────────────────────────────────────┐
│                        TEST PYRAMID                                  │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│                         /\                                           │
│                        /  \     E2E Tests (ít nhất)                 │
│                       /    \    - Full user flows                   │
│                      /______\   - Slow, expensive                   │
│                     /        \                                       │
│                    /          \  Integration Tests                  │
│                   /            \ - API + UI                         │
│                  /______________\                                    │
│                 /                \                                   │
│                /                  \ Component Tests                 │
│               /                    \ - Isolated components          │
│              /______________________|                                │
│             /                        \                               │
│            /                          \ Unit Tests (nhiều nhất)     │
│           /____________________________\                             │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### So Sánh Các Loại Test

| Loại Test | Mục đích | Khi chạy | Thời gian | Commands |
|-----------|----------|----------|-----------|----------|
| **Smoke** | Verify build hoạt động | Mỗi build | 5-15 phút | `make test-android-smoke` |
| **Regression** | Verify không có bug mới | Trước release | 1-4 giờ | `make test-android-regression` |
| **Sanity** | Verify fix bug thành công | Sau fix bug | 15-30 phút | `make test-android TAGS=sanity` |
| **UI/Visual** | Verify giao diện | Sau thay đổi UI | 30-60 phút | `make test-android TAGS=ui` |
| **Performance** | Verify tốc độ/memory | Định kỳ | 1-2 giờ | Custom scripts |
| **Security** | Verify bảo mật | Trước release | 30-60 phút | `make test-android TAGS=security` |

---

## 2. Quy Trình Test Theo Giai Đoạn

### 2.1 Daily Testing (Hàng ngày)

```
09:00 ─────────────────────────────────────────────────────── 18:00
  │                                                              │
  ├── Smoke Test (tự động - CI/CD)                              │
  │   └── Chạy khi có build mới                                 │
  │                                                              │
  ├── Development Testing                                        │
  │   └── Test features đang phát triển                         │
  │                                                              │
  └── Bug Verification                                           │
      └── Verify bugs đã fix                                     │
```

**Commands:**
```bash
# Morning check
make test-smoke

# Test feature đang phát triển
make test-android TAGS=wip

# Verify bug fixes
make test-android TAGS=bugfix
```

### 2.2 Sprint Testing

```
Sprint Start ─────────────────────────────────────── Sprint End
     │                                                      │
     ├── Week 1: Feature Development                        │
     │   └── Smoke tests daily                              │
     │   └── Unit/Component tests                           │
     │                                                      │
     ├── Week 2: Integration                                │
     │   └── Integration tests                              │
     │   └── Partial regression                             │
     │                                                      │
     └── Week 3: Stabilization                              │
         └── Full regression                                │
         └── Bug fixing & re-testing                        │
```

### 2.3 Release Testing

```
Code Freeze ─────────────────────────────────────── Release
     │                                                  │
     Day 1: Full Regression Test                        │
     │       └── All platforms                          │
     │       └── All priorities                         │
     │                                                  │
     Day 2: Bug Triage & Fix                            │
     │       └── Fix critical bugs                      │
     │       └── Re-test failed cases                   │
     │                                                  │
     Day 3: Final Verification                          │
             └── Sanity test                            │
             └── Go/No-Go decision                      │
```

---

## 3. Test Tags Reference

### Priority Tags
```robot
[Tags]    P0    # Critical - Must pass - Core features
[Tags]    P1    # High - Should pass - Important features
[Tags]    P2    # Medium - Nice to pass - Secondary features
[Tags]    P3    # Low - Optional - Edge cases
```

### Type Tags
```robot
[Tags]    smoke       # Smoke tests
[Tags]    regression  # Regression tests
[Tags]    sanity      # Sanity tests
[Tags]    ui          # UI tests
[Tags]    security    # Security tests
[Tags]    performance # Performance tests
```

### Result Tags
```robot
[Tags]    positive    # Happy path
[Tags]    negative    # Error handling
[Tags]    boundary    # Edge cases
[Tags]    validation  # Input validation
```

### Feature Tags
```robot
[Tags]    login       # Login feature
[Tags]    home        # Home feature
[Tags]    cart        # Cart feature
[Tags]    checkout    # Checkout feature
[Tags]    profile     # Profile feature
```

### Status Tags
```robot
[Tags]    wip         # Work in progress
[Tags]    skip        # Skip execution
[Tags]    flaky       # Flaky test (unstable)
[Tags]    bugfix      # Related to bug fix
```

---

## 4. Commands Cheat Sheet

### Basic Commands

```bash
# ===== SMOKE TESTS =====
make test-android-smoke        # Android smoke
make test-ios-smoke            # iOS smoke
make test-smoke                # Both platforms

# ===== REGRESSION TESTS =====
make test-android-regression   # Android regression
make test-ios-regression       # iOS regression
make test-regression           # Both platforms

# ===== ALL TESTS =====
make test-android-all          # All Android tests
make test-ios-all              # All iOS tests
make test-all                  # All tests both platforms
```

### Custom Commands

```bash
# ===== BY TAG =====
make test-android TAGS=login           # Login tests only
make test-android TAGS=P0              # Critical tests only
make test-android TAGS=positive        # Positive tests only

# ===== BY FILE =====
make test-suite SUITE=tests/android/android_login_tests.robot

# ===== EXCLUDE TAGS =====
make test-exclude-tag EXCLUDE=skip     # Exclude skipped
make test-exclude-tag EXCLUDE=flaky    # Exclude flaky

# ===== PARALLEL =====
make test-android-parallel THREADS=4   # Run with 4 threads
```

### Robot Framework Commands

```bash
# Run với nhiều điều kiện
robot --include smoke --include critical tests/
robot --include loginANDpositive tests/
robot --include P0ORP1 tests/
robot --exclude skip --exclude flaky tests/

# Run với variables
robot --variable PLATFORM:android tests/
robot --variable EMAIL:test@test.com tests/

# Run với output options
robot --outputdir reports/custom --name "Custom Run" tests/

# Dry run (check syntax)
robot --dryrun tests/

# Debug mode
robot --loglevel DEBUG tests/
```

---

## 5. Workflow Diagrams

### 5.1 Daily Workflow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   New Build │────▶│ Smoke Test  │────▶│   Pass?     │
└─────────────┘     └─────────────┘     └──────┬──────┘
                                               │
                         ┌─────────────────────┼─────────────────────┐
                         │ YES                 │                 NO  │
                         ▼                     │                     ▼
                ┌─────────────┐                │            ┌─────────────┐
                │  Continue   │                │            │ Block Build │
                │  Testing    │                │            │ Fix Issues  │
                └─────────────┘                │            └─────────────┘
                                               │
```

### 5.2 Bug Fix Workflow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Bug Found  │────▶│ Create Test │────▶│  Fix Bug    │
└─────────────┘     │   for Bug   │     └──────┬──────┘
                    └─────────────┘            │
                                               ▼
                                      ┌─────────────┐
                                      │  Run Test   │
                                      └──────┬──────┘
                                             │
                    ┌────────────────────────┼────────────────────────┐
                    │ PASS                   │                   FAIL │
                    ▼                        │                        ▼
           ┌─────────────┐                   │               ┌─────────────┐
           │ Close Bug   │                   │               │ Reopen Bug  │
           │ Merge Code  │                   │               │ Continue Fix│
           └─────────────┘                   │               └─────────────┘
```

### 5.3 Release Workflow

```
┌─────────────┐
│ Code Freeze │
└──────┬──────┘
       │
       ▼
┌─────────────┐     ┌─────────────┐
│   Smoke     │────▶│   Pass?     │──── NO ───▶ Fix & Retry
└─────────────┘     └──────┬──────┘
                           │ YES
                           ▼
┌─────────────┐     ┌─────────────┐
│ Regression  │────▶│  Pass Rate  │
└─────────────┘     │   > 95%?    │
                    └──────┬──────┘
                           │
          ┌────────────────┼────────────────┐
          │ YES            │            NO  │
          ▼                │                ▼
   ┌─────────────┐         │         ┌─────────────┐
   │   Sanity    │         │         │  Fix Bugs   │
   │    Test     │         │         │  Re-test    │
   └──────┬──────┘         │         └─────────────┘
          │                │
          ▼                │
   ┌─────────────┐         │
   │  Release    │         │
   │  Decision   │         │
   └─────────────┘         │
```

---

## 6. Test Reporting

### Report Locations

```
reports/
├── smoke/
│   ├── report.html
│   ├── log.html
│   └── output.xml
├── regression/
│   ├── report.html
│   ├── log.html
│   └── output.xml
└── custom/
    └── ...
```

### View Reports

```bash
# Open latest report
make open-report

# Generate combined report
make report

# Manual open
open reports/regression/report.html
```

### Report Template

```markdown
# Test Execution Report

## Summary
| Metric | Value |
|--------|-------|
| Test Type | Regression |
| Platform | Android |
| Date | 2024-XX-XX |
| Duration | 2h 30m |
| Total | 150 |
| Passed | 145 |
| Failed | 5 |
| Pass Rate | 96.7% |

## Environment
- Device: Pixel 7 Emulator
- OS: Android 14
- App Version: 1.2.3
- Appium: 2.0.0

## Results by Priority
| Priority | Total | Pass | Fail | Rate |
|----------|-------|------|------|------|
| P0 | 20 | 20 | 0 | 100% |
| P1 | 50 | 48 | 2 | 96% |
| P2 | 60 | 57 | 3 | 95% |
| P3 | 20 | 20 | 0 | 100% |

## Failed Tests
| ID | Name | Priority | Error |
|----|------|----------|-------|
| TC_001 | ... | P1 | ... |

## Recommendations
- Fix P1 bugs before release
- Re-test TC_001 after fix
```

---

## 7. Quick Reference

### Khi nào chạy test gì?

| Situation | Test Type | Command |
|-----------|-----------|---------|
| New build | Smoke | `make test-smoke` |
| New feature done | Feature tests | `make test-android TAGS=feature_name` |
| Bug fixed | Sanity | `make test-android TAGS=bugfix` |
| Before release | Full regression | `make test-regression` |
| UI changed | UI tests | `make test-android TAGS=ui` |
| Performance concern | Performance | Custom |

### Test Priority Guide

| Nếu có thời gian... | Chạy |
|---------------------|------|
| 15 phút | P0 only |
| 30 phút | P0 + P1 |
| 1 giờ | P0 + P1 + P2 |
| 2+ giờ | Full regression |

### Troubleshooting

| Vấn đề | Giải pháp |
|--------|-----------|
| Test flaky | Re-run, add waits |
| Element not found | Check locator, increase timeout |
| App crash | Check logs, report bug |
| Slow tests | Run parallel |
| Many failures | Run smoke first |
