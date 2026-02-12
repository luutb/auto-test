# ==============================================================================
# Mobile Automation Framework - Makefile
# ==============================================================================
# Usage: make <command>
# Run 'make help' for available commands
# ==============================================================================

# Variables
SHELL := /bin/bash
PYTHON := python3
PIP := pip3
ROBOT := robot
PABOT := pabot
APPIUM := appium

# Directories
TEST_DIR := tests
ANDROID_TEST_DIR := $(TEST_DIR)/android
IOS_TEST_DIR := $(TEST_DIR)/ios
REPORT_DIR := reports
OUTPUT_DIR := reports

# Default values
PLATFORM ?= ios
TAGS ?= smoke
THREADS ?= 2

# Colors for output
GREEN := \033[0;32m
YELLOW := \033[0;33m
RED := \033[0;31m
NC := \033[0m # No Color

# ==============================================================================
# HELP
# ==============================================================================

.PHONY: help
help: ## Show this help message
	@echo "$(GREEN)Mobile Automation Framework - Available Commands$(NC)"
	@echo "=================================================="
	@echo ""
	@echo "$(YELLOW)Setup Commands:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | grep -E 'install|setup' | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Test Execution Commands:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | grep -E 'test|run' | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Utility Commands:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | grep -vE 'install|setup|test|run' | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Examples:$(NC)"
	@echo "  make test-android-smoke       # Run Android smoke tests"
	@echo "  make test-ios-all             # Run all iOS tests"
	@echo "  make test-android TAGS=login  # Run Android login tests"
	@echo "  make test-parallel            # Run tests in parallel"

# ==============================================================================
# SETUP & INSTALLATION
# ==============================================================================

.PHONY: install
install: ## Install all dependencies
	@echo "$(GREEN)Installing dependencies...$(NC)"
	$(PIP) install -r requirements.txt
	@echo "$(GREEN)Dependencies installed successfully!$(NC)"

.PHONY: install-dev
install-dev: ## Install development dependencies
	@echo "$(GREEN)Installing development dependencies...$(NC)"
	$(PIP) install -r requirements-dev.txt
	@echo "$(GREEN)Development dependencies installed!$(NC)"

.PHONY: setup
setup: install ## Complete setup (install deps + create dirs)
	@echo "$(GREEN)Setting up project...$(NC)"
	mkdir -p $(REPORT_DIR)
	mkdir -p data/testdata
	mkdir -p data/credentials
	@echo "$(GREEN)Setup complete!$(NC)"

.PHONY: setup-appium
setup-appium: ## Setup Appium server and drivers
	@echo "$(GREEN)Installing Appium...$(NC)"
	npm install -g appium
	appium driver install uiautomator2
	appium driver install xcuitest
	@echo "$(GREEN)Appium setup complete!$(NC)"

# ==============================================================================
# APPIUM SERVER
# ==============================================================================

.PHONY: start-appium
start-appium: ## Start Appium server
	@echo "$(GREEN)Starting Appium server...$(NC)"
	$(APPIUM) --address 127.0.0.1 --port 4723 &
	@sleep 3
	@echo "$(GREEN)Appium server started on http://127.0.0.1:4723$(NC)"

.PHONY: stop-appium
stop-appium: ## Stop Appium server
	@echo "$(YELLOW)Stopping Appium server...$(NC)"
	-pkill -f appium || true
	@echo "$(GREEN)Appium server stopped$(NC)"

.PHONY: restart-appium
restart-appium: stop-appium start-appium ## Restart Appium server

# ==============================================================================
# ANDROID TESTS
# ==============================================================================

.PHONY: test-android
test-android: ## Run Android tests with optional TAGS (default: smoke)
	@echo "$(GREEN)Running Android tests with tags: $(TAGS)$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--include $(TAGS) \
		--outputdir $(OUTPUT_DIR)/android \
		--name "Android_$(TAGS)" \
		$(ANDROID_TEST_DIR)

.PHONY: test-android-smoke
test-android-smoke: ## Run Android smoke tests
	@echo "$(GREEN)Running Android smoke tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--include smoke \
		--outputdir $(OUTPUT_DIR)/android/smoke \
		--name "Android_Smoke" \
		$(ANDROID_TEST_DIR)

.PHONY: test-android-regression
test-android-regression: ## Run Android regression tests
	@echo "$(GREEN)Running Android regression tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--include regression \
		--outputdir $(OUTPUT_DIR)/android/regression \
		--name "Android_Regression" \
		$(ANDROID_TEST_DIR)

.PHONY: test-android-all
test-android-all: ## Run all Android tests
	@echo "$(GREEN)Running all Android tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--outputdir $(OUTPUT_DIR)/android/all \
		--name "Android_All" \
		$(ANDROID_TEST_DIR)

.PHONY: test-android-login
test-android-login: ## Run Android login tests
	@echo "$(GREEN)Running Android login tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--include login \
		--outputdir $(OUTPUT_DIR)/android/login \
		--name "Android_Login" \
		$(ANDROID_TEST_DIR)/android_login_tests.robot

.PHONY: test-android-home
test-android-home: ## Run Android home page tests
	@echo "$(GREEN)Running Android home tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:android \
		--include home \
		--outputdir $(OUTPUT_DIR)/android/home \
		--name "Android_Home" \
		$(ANDROID_TEST_DIR)/android_home_tests.robot

# ==============================================================================
# iOS TESTS
# ==============================================================================

.PHONY: test-ios
test-ios: ## Run iOS tests with optional TAGS (default: smoke)
	@echo "$(GREEN)Running iOS tests with tags: $(TAGS)$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--include $(TAGS) \
		--outputdir $(OUTPUT_DIR)/ios \
		--name "iOS_$(TAGS)" \
		$(IOS_TEST_DIR)

.PHONY: test-ios-smoke
test-ios-smoke: ## Run iOS smoke tests
	@echo "$(GREEN)Running iOS smoke tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--include smoke \
		--outputdir $(OUTPUT_DIR)/ios/smoke \
		--name "iOS_Smoke" \
		$(IOS_TEST_DIR)

.PHONY: test-ios-regression
test-ios-regression: ## Run iOS regression tests
	@echo "$(GREEN)Running iOS regression tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--include regression \
		--outputdir $(OUTPUT_DIR)/ios/regression \
		--name "iOS_Regression" \
		$(IOS_TEST_DIR)

.PHONY: test-ios-all
test-ios-all: ## Run all iOS tests
	@echo "$(GREEN)Running all iOS tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--outputdir $(OUTPUT_DIR)/ios/all \
		--name "iOS_All" \
		$(IOS_TEST_DIR)

.PHONY: test-ios-login
test-ios-login: ## Run iOS login tests
	@echo "$(GREEN)Running iOS login tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--include login \
		--outputdir $(OUTPUT_DIR)/ios/login \
		--name "iOS_Login" \
		$(IOS_TEST_DIR)/ios_login_tests.robot

.PHONY: test-ios-home
test-ios-home: ## Run iOS home page tests
	@echo "$(GREEN)Running iOS home tests...$(NC)"
	$(ROBOT) \
		--variable PLATFORM:ios \
		--include home \
		--outputdir $(OUTPUT_DIR)/ios/home \
		--name "iOS_Home" \
		$(IOS_TEST_DIR)/ios_home_tests.robot

# ==============================================================================
# PARALLEL EXECUTION
# ==============================================================================

.PHONY: test-parallel
test-parallel: ## Run tests in parallel (requires pabot)
	@echo "$(GREEN)Running tests in parallel ($(THREADS) threads)...$(NC)"
	$(PABOT) \
		--processes $(THREADS) \
		--outputdir $(OUTPUT_DIR)/parallel \
		--name "Parallel_Tests" \
		$(TEST_DIR)

.PHONY: test-android-parallel
test-android-parallel: ## Run Android tests in parallel
	@echo "$(GREEN)Running Android tests in parallel...$(NC)"
	$(PABOT) \
		--processes $(THREADS) \
		--variable PLATFORM:android \
		--outputdir $(OUTPUT_DIR)/android/parallel \
		--name "Android_Parallel" \
		$(ANDROID_TEST_DIR)

.PHONY: test-ios-parallel
test-ios-parallel: ## Run iOS tests in parallel
	@echo "$(GREEN)Running iOS tests in parallel...$(NC)"
	$(PABOT) \
		--processes $(THREADS) \
		--variable PLATFORM:ios \
		--outputdir $(OUTPUT_DIR)/ios/parallel \
		--name "iOS_Parallel" \
		$(IOS_TEST_DIR)

# ==============================================================================
# ALL PLATFORM TESTS
# ==============================================================================

.PHONY: test-all
test-all: test-android-all test-ios-all ## Run all tests on both platforms

.PHONY: test-smoke
test-smoke: test-android-smoke test-ios-smoke ## Run smoke tests on both platforms

.PHONY: test-regression
test-regression: test-android-regression test-ios-regression ## Run regression on both platforms

# ==============================================================================
# CUSTOM TEST EXECUTION
# ==============================================================================

.PHONY: test-suite
test-suite: ## Run specific test suite (SUITE=path/to/suite.robot)
	@echo "$(GREEN)Running test suite: $(SUITE)$(NC)"
	$(ROBOT) \
		--variable PLATFORM:$(PLATFORM) \
		--outputdir $(OUTPUT_DIR)/custom \
		$(SUITE)

.PHONY: test-by-tag
test-by-tag: ## Run tests by tag (TAGS=tag1,tag2)
	@echo "$(GREEN)Running tests with tags: $(TAGS)$(NC)"
	$(ROBOT) \
		--variable PLATFORM:$(PLATFORM) \
		--include $(TAGS) \
		--outputdir $(OUTPUT_DIR)/tagged \
		$(TEST_DIR)

.PHONY: test-exclude-tag
test-exclude-tag: ## Run tests excluding tag (EXCLUDE=skip)
	@echo "$(GREEN)Running tests excluding: $(EXCLUDE)$(NC)"
	$(ROBOT) \
		--variable PLATFORM:$(PLATFORM) \
		--exclude $(EXCLUDE) \
		--outputdir $(OUTPUT_DIR)/excluded \
		$(TEST_DIR)

# ==============================================================================
# REPORTING
# ==============================================================================

.PHONY: report
report: ## Generate combined report from multiple outputs
	@echo "$(GREEN)Generating combined report...$(NC)"
	rebot \
		--outputdir $(OUTPUT_DIR)/combined \
		--name "Combined_Report" \
		$(OUTPUT_DIR)/*/output.xml

.PHONY: open-report
open-report: ## Open latest report in browser
	@echo "$(GREEN)Opening report...$(NC)"
	@open $(OUTPUT_DIR)/report.html 2>/dev/null || xdg-open $(OUTPUT_DIR)/report.html 2>/dev/null || echo "Please open $(OUTPUT_DIR)/report.html manually"

# ==============================================================================
# CLEANUP
# ==============================================================================

.PHONY: clean
clean: ## Clean reports and output files
	@echo "$(YELLOW)Cleaning reports and output...$(NC)"
	rm -rf $(OUTPUT_DIR)/*
	rm -rf *.html *.xml *.png
	@echo "$(GREEN)Cleanup complete!$(NC)"

.PHONY: clean-all
clean-all: clean ## Clean everything including cache
	@echo "$(YELLOW)Cleaning all generated files...$(NC)"
	rm -rf __pycache__
	rm -rf .pytest_cache
	rm -rf *.pyc
	find . -name "*.pyc" -delete
	find . -name "__pycache__" -type d -delete
	@echo "$(GREEN)Full cleanup complete!$(NC)"

# ==============================================================================
# DEVELOPMENT
# ==============================================================================

.PHONY: lint
lint: ## Run Robot Framework lint
	@echo "$(GREEN)Running lint...$(NC)"
	robocop $(TEST_DIR) $(PAGES_DIR) $(RESOURCES_DIR)

.PHONY: format
format: ## Format Robot Framework files
	@echo "$(GREEN)Formatting files...$(NC)"
	robotidy $(TEST_DIR) pages resources

.PHONY: dry-run
dry-run: ## Dry run tests (validation only)
	@echo "$(GREEN)Running dry-run validation...$(NC)"
	$(ROBOT) \
		--dryrun \
		--variable PLATFORM:$(PLATFORM) \
		--outputdir $(OUTPUT_DIR)/dryrun \
		$(TEST_DIR)

.PHONY: check
check: lint dry-run ## Run all checks (lint + dry-run)

# ==============================================================================
# DEVICE MANAGEMENT
# ==============================================================================

.PHONY: list-android-devices
list-android-devices: ## List connected Android devices
	@echo "$(GREEN)Connected Android devices:$(NC)"
	adb devices

.PHONY: list-ios-simulators
list-ios-simulators: ## List available iOS simulators
	@echo "$(GREEN)Available iOS simulators:$(NC)"
	xcrun simctl list devices available

.PHONY: start-android-emulator
start-android-emulator: ## Start Android emulator (EMU_NAME required)
	@echo "$(GREEN)Starting emulator: $(EMU_NAME)$(NC)"
	emulator -avd $(EMU_NAME) &

.PHONY: start-ios-simulator
start-ios-simulator: ## Start iOS simulator (SIM_NAME required)
	@echo "$(GREEN)Starting simulator: $(SIM_NAME)$(NC)"
	xcrun simctl boot "$(SIM_NAME)" || true
	open -a Simulator

# ==============================================================================
# DEFAULT
# ==============================================================================

.DEFAULT_GOAL := help
