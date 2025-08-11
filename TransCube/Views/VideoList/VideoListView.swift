//
//  VideoListView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoListView: View {
    let category: VideoCategory
    @ObservedObject var videoStore: VideoStore
    @Binding var selectedItem: NavigationItem?
    @State private var searchText = ""
    @State private var viewMode: ViewMode = .grid

    var filteredVideos: [Video] {
        let categoryVideos = category == .all ? videoStore.videos : videoStore.videos.filter { $0.category == category }

        if searchText.isEmpty {
            return categoryVideos
        }
        return categoryVideos.filter { video in
            video.title.localizedCaseInsensitiveContains(searchText) ||
                video.channel.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        Group {
            if filteredVideos.isEmpty {
                VideoEmptyStateView(searchText: searchText)
            } else {
                if viewMode == .grid {
                    VideoGridView(videos: filteredVideos, selectedItem: $selectedItem)
                } else {
                    ScrollView {
                        VideoListLayoutView(videos: filteredVideos, selectedItem: $selectedItem)
                    }
                }
            }
        }
        .background(Color(NSColor.windowBackgroundColor))
        .toolbar {
            ToolbarSpacer(.flexible)

            ToolbarItem {
                Picker("View Mode", selection: $viewMode) {
                    ForEach(ViewMode.allCases, id: \.self) { mode in
                        Image(systemName: mode.icon)
                            .tag(mode)
                    }
                }
                .pickerStyle(.palette)
            }
        }
    }
}

#Preview {
    VideoListView(category: .all, videoStore: VideoStore(), selectedItem: .constant(.category(.all)))
        .frame(width: 900, height: 700)
}
