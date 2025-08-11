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
    @ObservedObject var videoStore: VideoStore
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
                    selectedItem = .channel(video.channel)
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
    let videoStore = VideoStore()
    let video = videoStore.videos.first ?? Video(
        title: "Sample Video",
        channel: "Sample Channel",
        duration: "10:00",
        thumbnailURL: "",
        videoURL: "",
    )
    return VideoDetailView(video: video, selectedItem: .constant(.video(video)), videoStore: videoStore)
        .frame(width: 900, height: 800)
}
