//
//  AddNewVideoView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct AddNewVideoView: View {
    @ObservedObject var videoStore: VideoStore
    @State private var youtubeURL = ""
    @State private var isProcessing = false
    @State private var showMetadata = false
    @State private var videoTitle = ""
    @State private var videoChannel = ""
    @State private var videoDuration = ""
    @State private var videoDescription = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                AddVideoHeaderView()

                URLInputSection(
                    youtubeURL: $youtubeURL,
                    isProcessing: isProcessing,
                    onFetch: fetchMetadata,
                )

                if showMetadata {
                    VideoMetadataSection(
                        title: videoTitle,
                        channel: videoChannel,
                        duration: videoDuration,
                        description: videoDescription,
                        onDownload: downloadVideo,
                        onCancel: resetForm,
                    )
                    .transition(.asymmetric(
                        insertion: .move(edge: .top).combined(with: .opacity),
                        removal: .opacity,
                    ))
                }

                Spacer()
            }
            .padding(30)
            .frame(maxWidth: 800, alignment: .leading)
        }
        .animation(.easeInOut, value: showMetadata)
    }

    private func fetchMetadata() {
        isProcessing = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            videoTitle = "Mock Video Title - \(youtubeURL.suffix(10))"
            videoChannel = "Sample Channel"
            videoDuration = "15:42"
            videoDescription = "This is a mock description for the video. In a real implementation, this would contain the actual video description fetched from YouTube API."
            showMetadata = true
            isProcessing = false
        }
    }

    private func downloadVideo() {
        videoStore.addVideo(url: youtubeURL)
        resetForm()
    }

    private func resetForm() {
        youtubeURL = ""
        showMetadata = false
        videoTitle = ""
        videoChannel = ""
        videoDuration = ""
        videoDescription = ""
    }
}

#Preview {
    AddNewVideoView(videoStore: VideoStore())
        .frame(width: 800, height: 600)
}
