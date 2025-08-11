.PHONY: help format build clean test run install-deps

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-20s %s\n", $$1, $$2}'

format: ## Format Swift code using swiftformat
	@echo "Formatting Swift code..."
	@swiftformat . --swiftversion 5.0

build: ## Build the project
	@echo "Building TransCube..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCube -configuration Debug build

build-release: ## Build for release
	@echo "Building TransCube (Release)..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCube -configuration Release build

clean: ## Clean build artifacts
	@echo "Cleaning build artifacts..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCube clean
	@rm -rf DerivedData

test: ## Run all tests
	@echo "Running tests..."
	@xcodebuild -project TransCube.xcodeproj test

test-unit: ## Run unit tests only
	@echo "Running unit tests..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCubeTests test

test-ui: ## Run UI tests only
	@echo "Running UI tests..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCubeUITests test

run: build ## Build and run the app
	@echo "Running TransCube..."
	@./DerivedData/TransCube/Build/Products/Debug/TransCube.app/Contents/MacOS/TransCube

install-deps: ## Install development dependencies
	@echo "Installing SwiftFormat..."
	@brew install swiftformat || echo "SwiftFormat might already be installed"

lint: ## Lint Swift code (dry run)
	@echo "Checking Swift code formatting..."
	@swiftformat . --lint --swiftversion 5.0

archive: ## Create an archive for distribution
	@echo "Creating archive..."
	@xcodebuild -project TransCube.xcodeproj -scheme TransCube -configuration Release archive -archivePath ./build/TransCube.xcarchive

open: ## Open project in Xcode
	@open TransCube.xcodeproj