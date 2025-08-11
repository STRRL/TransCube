# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview
TransCube is a macOS SwiftUI video management application for organizing, transcribing, and taking notes on video content. Built with Xcode 16 targeting macOS 26.0+.

## Essential Commands

### Build & Run
```bash
# Using Makefile (preferred)
make build              # Build debug version
make build-release      # Build release version
make run               # Build and run the app
make clean             # Clean build artifacts
make open              # Open in Xcode

# Direct Xcode commands
xcodebuild -project TransCube.xcodeproj -scheme TransCube -configuration Debug build
```

### Testing
```bash
make test              # Run all tests
make test-unit         # Run unit tests only
make test-ui           # Run UI tests only

# Run a single test
xcodebuild -project TransCube.xcodeproj -scheme TransCubeTests test -only-testing:TransCubeTests/SpecificTestClass/testMethod
```

### Code Quality
```bash
make format            # Format Swift code with swiftformat
make lint             # Check formatting without changes
make install-deps     # Install swiftformat via Homebrew
```

## Architecture

### Data Layer
**Models.swift**
- `Video`: Core model with title, channel, duration, URLs, transcript, summary
- `VideoStore`: ObservableObject managing video collection, persistence via UserDefaults
- Channel-based organization (videos grouped by channel/creator)

### Navigation System
**NavigationItem enum** defines all navigation states:
- `.allVideos` - Shows all videos
- `.channel(String)` - Shows videos from specific channel
- `.video(Video)` - Shows video detail view
- `.addNew` - Shows add video modal

### View Architecture
**Two-pane layout** with NavigationSplitView:
1. **Sidebar** (`SidebarView`): Search, "All Videos", collapsible "By Channel" section
2. **Detail** (`DetailView`): Routes to appropriate view based on NavigationItem

**Key View Hierarchies:**
- `ContentView` → Root container with NavigationSplitView
- `VideoListView` → Grid/list toggle for video browsing
- `VideoDetailView` → Tabbed interface (Transcript, Summary, Notes)
- `AddNewVideoView` → Modal for adding videos

### State Management
- **Central State**: `VideoStore` as `@StateObject` in ContentView
- **Passed Explicitly**: VideoStore passed as `@ObservedObject` (not via environment)
- **Navigation State**: `selectedItem: NavigationItem?` binding throughout views
- **Local UI State**: `@State` for search, view modes, expansion states

### UI Patterns
- **Collapsible sections**: "By Channel" with chevron indicators
- **View modes**: Grid/List toggle in VideoListView
- **Modal presentation**: Sheets for adding videos
- **Unified toolbar**: Hidden title bar, modern macOS styling
- **System colors**: Uses NSColor for proper dark/light mode support

## Key Implementation Details

### Persistence
- UserDefaults-based storage with JSON encoding
- Key: `"TransCube.Videos"`
- Mock data loads automatically if storage is empty

### Video Organization
- Primary organization by **channel** (content creator)
- Dynamic channel extraction from video data
- Badge counts show videos per channel

### Navigation Flow
- Back button in VideoDetailView navigates to video's channel
- Bookmark button in toolbar (UI only, no persistence yet)
- Search field in sidebar (UI only, implementation pending)

### Build Configuration
- Bundle ID: `design.boringboring.TransCube`
- Target: macOS 26.0+
- Swift 5.0 with concurrency
- App Sandbox enabled
- Development Team: J37U7L93HG

## Development Workflow

### Adding New Features
1. Update `NavigationItem` enum if new navigation state needed
2. Add case handling in `DetailView`
3. Update `VideoStore` for data management
4. Create view components in appropriate folder

### View Organization
```
Views/
├── VideoCard/      # Reusable card components
├── VideoList/      # List and grid layouts
├── VideoDetail/    # Detail view with tabs
├── AddVideo/       # Video addition workflow
├── Sidebar/        # Navigation sidebar
└── Shared/         # Common components (NavigationItem, EmptyStateView)
```

### Testing Approach
- Swift Testing framework (`@Test` attribute) for unit tests
- XCTest for UI tests
- Import with `@testable import TransCube`