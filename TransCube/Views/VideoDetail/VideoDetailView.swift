//
//  VideoDetailView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoDetailView: View {
    let video: Video
    @Binding var selectedItem: NavigationItem?
    @State private var selectedTab: DetailTab = .transcript
    @State private var isPlaying = false
    @State private var currentTime: Double = 0
    @State private var totalTime: Double = 100
    @State private var isBookmarked = false

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                VideoPlayerSection(
                    isPlaying: $isPlaying,
                    currentTime: $currentTime,
                    totalTime: totalTime,
                )

                VideoInfoSection(video: video)

                Divider()
                    .padding(.vertical)

                VideoTabsSection(
                    video: video,
                    selectedTab: $selectedTab,
                )
            }
        }
        .background(Color(NSColor.windowBackgroundColor))
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button(action: {
                    selectedItem = .category(video.category)
                }) {
                    Image(systemName: "chevron.left")
                }
                .help("Go Back")
            }

            ToolbarItem(placement: .primaryAction) {
                Button(action: {
                    isBookmarked.toggle()
                }) {
                    Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                }
                .help(isBookmarked ? "Remove Bookmark" : "Add Bookmark")
            }
        }
    }
}

#Preview {
    VideoDetailView(video: Video.mockVideos[0], selectedItem: .constant(.video(Video.mockVideos[0])))
        .frame(width: 900, height: 800)
}
