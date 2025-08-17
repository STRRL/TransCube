//
//  Models.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Combine
import Foundation

// MARK: - Processing Status

enum ProcessingStatus: Equatable {
    case notStarted
    case inProgress(progress: Double)
    case completed
    case failed(error: NSError)
}

struct DownloadProgress: Equatable {
    var percentage: Double = 0.0
    var speed: String = ""
    var timeRemaining: String?
    var downloadedSize: String = ""
    var totalSize: String = ""
}

struct Video: Identifiable {
    let id: UUID
    let title: String
    let channel: String
    let duration: String
    let thumbnailURL: String
    let videoURL: String
    let addedDate: Date
    var transcript: String
    let summary: String

    // YouTube metadata
    var youtubeVideoId: String?
    var youtubeMetadata: [String: Any]?

    // File references
    var videoFilename: String?
    var audioFilename: String?
    var transcriptFilename: String?
    var folderName: String?

    // Processing status (needs to be mutable for updates)
    var downloadStatus: ProcessingStatus = .notStarted
    var transcriptionStatus: ProcessingStatus = .notStarted
    var transcriptionLanguage: String?
    var downloadProgress: DownloadProgress = .init()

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
        youtubeVideoId: String? = nil,
        youtubeMetadata: [String: Any]? = nil,
        videoFilename: String? = nil,
        audioFilename: String? = nil,
        transcriptFilename: String? = nil,
        folderName: String? = nil,
        downloadStatus: ProcessingStatus = .notStarted,
        transcriptionStatus: ProcessingStatus = .notStarted,
        transcriptionLanguage: String? = nil,
        downloadProgress: DownloadProgress = DownloadProgress(),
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
        self.youtubeVideoId = youtubeVideoId
        self.youtubeMetadata = youtubeMetadata
        self.videoFilename = videoFilename
        self.audioFilename = audioFilename
        self.transcriptFilename = transcriptFilename
        self.folderName = folderName
        self.downloadStatus = downloadStatus
        self.transcriptionStatus = transcriptionStatus
        self.transcriptionLanguage = transcriptionLanguage
        self.downloadProgress = downloadProgress
    }
}

class VideoStore: ObservableObject {
    @Published var videos: [Video] = []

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
}
