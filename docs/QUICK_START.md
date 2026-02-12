# Quick Start Guide

## Bắt đầu trong 5 phút

### Step 1: Cài đặt (1 lần duy nhất)

```bash
cd Mobile_Automation

# Cài đặt dependencies
make setup

# Cài đặt Appium (nếu chưa có)
make setup-appium
```

### Step 2: Cấu hình thiết bị

**Android** - Sửa file `config/android_config.yaml`:
```yaml
capabilities:
  deviceName: "TÊN_DEVICE_CỦA_BẠN"      # Ví dụ: "Pixel 7"
  platformVersion: "14"                  # Version Android
  appPackage: "com.your.app"             # Package app
  appActivity: ".MainActivity"           # Activity chính
```

**iOS** - Sửa file `config/ios_config.yaml`:
```yaml
capabilities:
  deviceName: "iPhone 16 Pro"
  platformVersion: "18.6"
  bundleId: "com.your.app"
```

### Step 3: Start Appium

```bash
make start-appium
```

### Step 4: Chạy test đầu tiên

```bash
# Chạy smoke test
make test-android-smoke

# Hoặc iOS
make test-ios-smoke
```

### Step 5: Xem kết quả

```bash
make open-report
```

---

## Viết Test Case đầu tiên

### Copy template và sửa

```bash
# Copy file example
cp examples/02_login_test_example.robot tests/android/my_first_test.robot
```

### Sửa file `my_first_test.robot`:

1. **Sửa locators** theo app của bạn
2. **Sửa test data** (email, password)
3. **Sửa app package/bundle ID**

### Chạy test

```bash
make test-suite SUITE=tests/android/my_first_test.robot
```

---

## Commands thường dùng

```bash
# Xem tất cả commands
make help

# Smoke tests
make test-android-smoke
make test-ios-smoke

# Regression tests
make test-android-regression

# Test theo tag
make test-android TAGS=login
make test-android TAGS=P0

# Start/Stop Appium
make start-appium
make stop-appium

# Xem devices
make list-android-devices
make list-ios-simulators

# Clean reports
make clean
```

---

## Cấu trúc thư mục quan trọng

```
Mobile_Automation/
│
├── tests/              ← VIẾT TEST Ở ĐÂY
│   ├── android/
│   └── ios/
│
├── pages/              ← Page Objects
│   ├── android/
│   └── ios/
│
├── resources/
│   ├── locators/       ← Element locators
│   └── keywords/       ← Reusable keywords
│
├── config/             ← Cấu hình devices
├── examples/           ← Ví dụ mẫu
└── docs/               ← Tài liệu
```

---

## Tài liệu tham khảo

| Tài liệu | Mô tả |
|----------|-------|
| [README.md](../README.md) | Tổng quan project |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Kiến trúc chi tiết |
| [examples/](../examples/) | Các ví dụ mẫu |
| [processes/SMOKE_TEST_PROCESS.md](processes/SMOKE_TEST_PROCESS.md) | Quy trình Smoke Test |
| [processes/REGRESSION_TEST_PROCESS.md](processes/REGRESSION_TEST_PROCESS.md) | Quy trình Regression |
| [processes/TESTING_GUIDE.md](processes/TESTING_GUIDE.md) | Hướng dẫn tổng hợp |
| [LOCATORS.md](LOCATORS.md) | Cách viết locators |

---

## Troubleshooting

| Lỗi | Giải pháp |
|-----|-----------|
| "Appium connection failed" | Chạy `make start-appium` |
| "Device not found" | Check `adb devices` hoặc simulator |
| "Element not found" | Check locator, tăng timeout |
| "App not installed" | Install app trước khi test |
