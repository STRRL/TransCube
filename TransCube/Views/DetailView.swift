//
//  DetailView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct DetailView: View {
    @Binding var selectedItem: NavigationItem?
    @ObservedObject var videoStore: VideoStore

    var body: some View {
        Group {
            if let selectedItem {
                switch selectedItem {
                case .addNew:
                    AddNewVideoView(videoStore: videoStore)
                case .allVideos:
                    VideoListView(channel: nil, videoStore: videoStore, selectedItem: $selectedItem)
                case let .channel(channelName):
                    VideoListView(channel: channelName, videoStore: videoStore, selectedItem: $selectedItem)
                case let .video(video):
                    VideoDetailView(video: video, selectedItem: $selectedItem, videoStore: videoStore)
                }
            } else {
                EmptyStateView()
            }
        }
    }
}

#Preview {
    DetailView(selectedItem: .constant(nil), videoStore: VideoStore())
        .frame(width: 800, height: 600)
}
