//
//  VideoListView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoListView: View {
    let channel: String?
    @EnvironmentObject var viewModel: TransCubeViewModel

    var displayTitle: String {
        channel ?? "All Videos"
    }

    var filteredVideos: [Video] {
        viewModel.filteredVideos(for: channel)
    }

    var body: some View {
        Group {
            if filteredVideos.isEmpty {
                VideoEmptyStateView(searchText: viewModel.searchText)
            } else {
                if viewModel.viewMode == .grid {
                    VideoGridView(videos: filteredVideos, selectedItem: $viewModel.selectedItem)
                } else {
                    ScrollView {
                        VideoListLayoutView(videos: filteredVideos, selectedItem: $viewModel.selectedItem)
                    }
                }
            }
        }
        .background(Color(NSColor.windowBackgroundColor))
        .toolbar {
            ToolbarSpacer(.flexible)

            ToolbarItem {
                Picker("View Mode", selection: $viewModel.viewMode) {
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
    VideoListView(channel: nil)
        .environmentObject(TransCubeViewModel())
        .frame(width: 900, height: 700)
}
