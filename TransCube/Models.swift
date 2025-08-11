//
//  Models.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Combine
import Foundation
import SwiftUI

struct Video: Identifiable {
    let id: UUID
    let title: String
    let channel: String
    let duration: String
    let thumbnailURL: String
    let videoURL: String
    let addedDate: Date
    let transcript: String
    let summary: String

    init(
        id: UUID = UUID(),
        title: String,
        channel: String,
        duration: String,
        thumbnailURL: String,
        videoURL: String,
        addedDate: Date = Date(),
        transcript: String = "",
        summary: String = "",
    ) {
        self.id = id
        self.title = title
        self.channel = channel
        self.duration = duration
        self.thumbnailURL = thumbnailURL
        self.videoURL = videoURL
        self.addedDate = addedDate
        self.transcript = transcript
        self.summary = summary
    }
}

class VideoStore: ObservableObject {
    @Published var videos: [Video] = []
    @Published var selectedVideo: Video?

    init() {
        // Initialize empty, mock data will be loaded from ViewModel
    }

    // MARK: - Computed Properties

    var allChannels: [String] {
        Array(Set(videos.map(\.channel))).sorted()
    }

    func videosForChannel(_ channel: String) -> [Video] {
        videos.filter { $0.channel == channel }
    }

    // MARK: - Video Management

    func addVideo(url: String) {
        let newVideo = Video(
            title: "New Video from \(url)",
            channel: "Sample Channel",
            duration: "10:30",
            thumbnailURL: "https://example.com/new-thumb.jpg",
            videoURL: url,
            addedDate: Date(),
            transcript: "This is a mock transcript for the new video...",
            summary: "Mock summary for the newly added video.",
        )
        videos.append(newVideo)
    }

    func updateVideo(_ video: Video) {
        if let index = videos.firstIndex(where: { $0.id == video.id }) {
            videos[index] = video
        }
    }

    func deleteVideo(_ video: Video) {
        videos.removeAll { $0.id == video.id }
    }
}
