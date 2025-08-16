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
    @State private var selectedTab: DetailTab = .about
    @State private var isPlaying = false
    @State private var currentTime: Double = 0
    @State private var totalTime: Double = 100
    @State private var isBookmarked = false
    @State private var isInspectorVisible = true
    @EnvironmentObject var viewModel: TransCubeViewModel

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
        .inspector(isPresented: $isInspectorVisible) {
            InspectorView()
                .environmentObject(viewModel)
                .inspectorColumnWidth(min: 200, ideal: 300, max: 400)
        }
        .toolbar {
            ToolbarSpacer()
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

            ToolbarItem(placement: .primaryAction) {
                Button(action: {
                    // Share action
                }) {
                    Image(systemName: "square.and.arrow.up")
                }
                .help("Share")
            }

            ToolbarItem(placement: .primaryAction) {
                Button(action: {
                    withAnimation {
                        isInspectorVisible.toggle()
                    }
                }) {
                    Image(systemName: "sidebar.right")
                }
                .help(isInspectorVisible ? "Hide Inspector" : "Show Inspector")
            }
        }
    }
}

#Preview {
    let viewModel = TransCubeViewModel()
    let video = viewModel.store.videos.first ?? Video(
        title: "Sample Video",
        channel: "Sample Channel",
        duration: "10:00",
        thumbnailURL: "",
        videoURL: "",
        addedDate: Date(),
        transcript: "Sample transcript",
        summary: "Sample summary",
    )
    return VideoDetailView(video: video, selectedItem: .constant(.video(video)), videoStore: viewModel.store)
        .environmentObject(viewModel)
        .frame(width: 900, height: 800)
}
