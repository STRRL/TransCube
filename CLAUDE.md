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
make test              # Run unit tests
make test-unit         # Run unit tests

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
- `VideoStore`: ObservableObject managing video collection, clean data layer without mock data
- Channel-based organization (videos grouped by channel/creator)

### ViewModel Layer
**TransCubeViewModel.swift**
- `TransCubeViewModel`: Central ViewModel managing all application state
  - `store: VideoStore` - Video data management
  - `selectedItem: NavigationItem?` - Navigation state
  - `searchText: String` - Unified search state for sidebar and video list
  - `currentVideo: CurrentVideoMetadata` - State for video being added
  - UI states: `isChannelsExpanded`, `viewMode`
- `CurrentVideoMetadata`: Structured type for add video form data
- All data logic extracted from Views into ViewModel
- Mock data initialization in ViewModel's `loadMockData()` method
- Injected as `@EnvironmentObject` to all child views
- **IMPORTANT**: Views should only contain UI logic; all data operations go through ViewModel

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
- **MVVM Pattern**: Clean separation between Views and business logic
- **Central ViewModel**: `TransCubeViewModel` as `@StateObject` in ContentView
- **Environment Injection**: ViewModel passed to all views via `.environmentObject()`
- **View Access**: All views use `@EnvironmentObject var viewModel: TransCubeViewModel`
- **State Categories**:
  - Navigation: `selectedItem` in ViewModel
  - Search: Unified `searchText` in ViewModel
  - UI Configuration: `viewMode`, `isChannelsExpanded` in ViewModel
  - Form Data: `currentVideo` structure for add video workflow
  - Local UI: `@State` only for view-specific ephemeral state

### UI Patterns
- **Collapsible sections**: "By Channel" with chevron indicators
- **View modes**: Grid/List toggle in VideoListView
- **Modal presentation**: Sheets for adding videos
- **Unified toolbar**: Hidden title bar, modern macOS styling
- **System colors**: Uses NSColor for proper dark/light mode support

## Key Implementation Details

### Persistence
- Persistent storage for videos (implementation TBD)
- Mock data loads from ViewModel on initialization

### Video Organization
- Primary organization by **channel** (content creator)
- Dynamic channel extraction from video data
- Badge counts show videos per channel

### Navigation Flow
- Back button in VideoDetailView navigates to video's channel
- Bookmark button in toolbar (UI only, no persistence yet)
- Search functionality in VideoListView filters by title and channel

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
3. Update `TransCubeViewModel` for state management
4. Update `VideoStore` for data operations
5. Create view components in appropriate folder
6. **Synchronize View and ViewModel changes** - ensure both are updated together

### Project Structure
```
TransCube/
├── Models.swift           # Data models (Video, VideoStore)
├── ViewModels/
│   └── TransCubeViewModel.swift  # Central ViewModel with mock data
├── Views/
│   ├── ContentView.swift  # Root view with ViewModel initialization
│   ├── DetailView.swift   # Main detail routing view
│   ├── VideoCard/         # Reusable card components
│   ├── VideoList/         # List and grid layouts
│   ├── VideoDetail/       # Detail view with tabs
│   ├── AddVideo/          # Video addition workflow
│   ├── Sidebar/           # Navigation sidebar
│   └── Shared/            # Common components (NavigationItem, EmptyStateView)
└── TransCubeApp.swift     # App entry point
```

### Testing Approach
- Swift Testing framework (`@Test` attribute) for unit tests
- Import with `@testable import TransCube`