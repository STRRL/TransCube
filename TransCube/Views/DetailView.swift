//
//  DetailView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct DetailView: View {
    @EnvironmentObject var viewModel: TransCubeViewModel

    var body: some View {
        Group {
            if let selectedItem = viewModel.selectedItem {
                switch selectedItem {
                case .addNew:
                    AddNewVideoView()
                case .allVideos:
                    VideoListView(channel: nil)
                case let .channel(channelName):
                    VideoListView(channel: channelName)
                case let .video(video):
                    VideoDetailView(video: video)
                }
            } else {
                EmptyStateView()
            }
        }
    }
}

#Preview {
    DetailView()
        .environmentObject(TransCubeViewModel())
        .frame(width: 800, height: 600)
}
