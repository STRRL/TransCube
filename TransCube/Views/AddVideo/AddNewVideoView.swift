//
//  AddNewVideoView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct AddNewVideoView: View {
    @EnvironmentObject var viewModel: TransCubeViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                AddVideoHeaderView()

                URLInputSection(
                    youtubeURL: $viewModel.currentVideo.url,
                    isProcessing: viewModel.currentVideo.isProcessing,
                    onFetch: { viewModel.fetchVideoMetadata() },
                )

                if viewModel.currentVideo.showMetadata {
                    VideoMetadataSection(
                        title: viewModel.currentVideo.title,
                        channel: viewModel.currentVideo.channel,
                        duration: viewModel.currentVideo.duration,
                        description: viewModel.currentVideo.description,
                        onDownload: { viewModel.downloadVideo() },
                        onCancel: { viewModel.resetAddVideoForm() },
                    )
                    .transition(.asymmetric(
                        insertion: .move(edge: .top).combined(with: .opacity),
                        removal: .opacity,
                    ))
                } else if !viewModel.currentVideo.isProcessing {
                    // Show popular videos when not processing and no metadata
                    PopularVideosSection()
                        .transition(.opacity)
                }

                Spacer()
            }
            .padding(30)
            .frame(maxWidth: 800, alignment: .leading)
        }
        .animation(.easeInOut, value: viewModel.currentVideo.showMetadata)
    }
}

#Preview {
    AddNewVideoView()
        .environmentObject(TransCubeViewModel())
        .frame(width: 800, height: 600)
}
