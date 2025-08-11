# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview
TransCube is a macOS SwiftUI video management application for organizing, transcribing, and taking notes on video content. Built with Xcode 16 targeting macOS 26.0+, using modern Swift concurrency and the new Swift Testing framework.

## Essential Commands

### Build & Run
```bash
# Using Makefile (preferred)
make build              # Build debug version
make build-release      # Build release version
make run               # Build and run the app
make clean             # Clean build artifacts

# Direct Xcode commands
xcodebuild -project TransCube.xcodeproj -scheme TransCube -configuration Debug build
./DerivedData/TransCube/Build/Products/Debug/TransCube.app/Contents/MacOS/TransCube
```

### Testing
```bash
# Run all tests
make test

# Run specific test suites
make test-unit         # Swift Testing framework tests
make test-ui           # XCTest UI tests

# Run a single test
xcodebuild -project TransCube.xcodeproj -scheme TransCubeTests test -only-testing:TransCubeTests/SpecificTestClass/testMethod
```

### Code Formatting
```bash
make format            # Format all Swift files with swiftformat
make lint             # Check formatting without changes
```

## Architecture

### Core Components

**Data Layer (`Models.swift`)**
- `Video`: Core data model with properties for title, channel, duration, URLs, category, transcript, and summary
- `VideoCategory`: Enum for categorizing videos (tech, news, culture, geography, science, education)
- `VideoStore`: ObservableObject managing video collection and filtering, shared across views via @EnvironmentObject

**View Architecture**
The app uses a three-column layout pattern:
1. **Sidebar** (`SidebarView`): Category navigation with icons
2. **Content List** (`VideoListView`): Grid/list view of filtered videos
3. **Detail View** (`VideoDetailView`): Video player, metadata, transcript, summary, and notes

**Key View Hierarchies:**
- `ContentView` → Main container with NavigationSplitView
- `VideoListLayoutView` → Handles view mode switching (grid/list)
- `VideoDetailView` → Tab-based detail view with player, transcript, summary, notes
- `AddNewVideoView` → Modal sheet for adding new videos

### State Management
- Uses SwiftUI's `@StateObject` for VideoStore initialization in ContentView
- `@EnvironmentObject` for accessing VideoStore in child views
- `@State` for local view state (selection, view modes, sheet presentation)
- Navigation state managed via `selectedVideo` binding

### Window Configuration
- Unified toolbar style with hidden title bar
- Custom window styling in `TransCubeApp.swift`

## Key Implementation Details

### Testing
- **Unit Tests**: Use Swift Testing framework with `@Test` attribute
- **UI Tests**: Use XCTest framework for integration testing
- Import test target with `@testable import TransCube`

### Security & Sandboxing
- App Sandbox enabled with readonly file access
- Hardened Runtime for enhanced security
- Development Team ID: J37U7L93HG

### View Organization
```
Views/
├── VideoCard/          # Card-based video display components
├── VideoList/          # List and grid layouts
├── VideoDetail/        # Detail view with tabs
├── AddVideo/          # Video addition workflow
├── Sidebar/           # Category navigation
└── Shared/            # Reusable components
```

## Build Configuration
- Bundle ID: design.boringboring.TransCube
- Target Platform: macOS 26.0+
- Swift Version: 5.0 with concurrency features
- Modern Swift features: MainActor isolation, approachable concurrency