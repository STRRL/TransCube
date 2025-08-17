//
//  VideoProcessingService.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Combine
import Foundation

class VideoProcessingService: ObservableObject {
    static let shared = VideoProcessingService()

    @Published var activeDownloads: Set<String> = []
    @Published var activeTranscriptions: Set<String> = []

    private let workspaceManager = WorkspaceManager.shared
    private let ytdlpService = YTDLPService.shared
    private let audioService = AudioExtractionService.shared
    private let transcriptionService = TranscriptionService.shared

    private init() {}

    // MARK: - Full Video Processing Pipeline

    func processNewVideo(
        url: String,
        progressHandler _: @escaping (DownloadProgress) -> Void,
    ) async throws -> Video {
        // Step 1: Fetch metadata
        let metadata = try await ytdlpService.fetchMetadata(for: url)

        guard let videoInfo = ytdlpService.extractVideoInfo(from: metadata) else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Failed to extract video information"],
            )
        }

        // Step 2: Check for duplicate
        if workspaceManager.checkForDuplicateYouTubeID(videoInfo.id) {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Video '\(videoInfo.title)' (ID: \(videoInfo.id)) already exists. Please delete the existing video first."],
            )
        }

        // Step 3: Select workspace if needed
        if workspaceManager.workspaceURL == nil {
            try await selectWorkspace()
        }

        // Step 4: Create video folder
        let videoFolder = try workspaceManager.createVideoFolder(for: videoInfo.title)

        // Step 5: Save metadata
        try saveMetadata(metadata, withYouTubeId: videoInfo.id, to: videoFolder)

        // Step 6: Create Video object
        let video = Video(
            title: videoInfo.title,
            channel: videoInfo.channel,
            duration: ytdlpService.formatDuration(videoInfo.duration),
            thumbnailURL: videoInfo.thumbnail,
            videoURL: url,
            youtubeVideoId: videoInfo.id,
            youtubeMetadata: metadata,
            folderName: videoFolder.lastPathComponent,
            downloadStatus: .notStarted,
        )

        return video
    }

    func downloadVideo(
        _ video: Video,
        progressHandler: @escaping (DownloadProgress) -> Void,
    ) async throws {
        guard let folderName = video.folderName,
              let workspace = workspaceManager.workspaceURL
        else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Video folder not found"],
            )
        }

        let videoFolder = workspace.appendingPathComponent(folderName)
        activeDownloads.insert(video.id.uuidString)

        defer {
            DispatchQueue.main.async {
                self.activeDownloads.remove(video.id.uuidString)
            }
        }

        try await ytdlpService.downloadVideo(
            url: video.videoURL,
            to: videoFolder,
            progressHandler: progressHandler,
        )

        // Extract audio immediately after download
        let videoPath = videoFolder.appendingPathComponent("video.mp4")
        let audioPath = videoFolder.appendingPathComponent("audio.mp3")

        if FileManager.default.fileExists(atPath: videoPath.path) {
            try await audioService.extractAudio(from: videoPath, to: audioPath)
        }
    }

    func transcribeVideo(
        _ video: Video,
        language: String? = nil,
    ) async throws -> String {
        guard let folderName = video.folderName,
              let workspace = workspaceManager.workspaceURL
        else {
            throw NSError(
                domain: "TransCube.Transcription",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Video folder not found"],
            )
        }

        let videoFolder = workspace.appendingPathComponent(folderName)
        let audioPath = videoFolder.appendingPathComponent("audio.mp3")
        let transcriptPath = videoFolder.appendingPathComponent("transcript.srt")

        guard FileManager.default.fileExists(atPath: audioPath.path) else {
            throw NSError(
                domain: "TransCube.Transcription",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Audio file not found. Please download the video first."],
            )
        }

        activeTranscriptions.insert(video.id.uuidString)

        defer {
            DispatchQueue.main.async {
                self.activeTranscriptions.remove(video.id.uuidString)
            }
        }

        try await transcriptionService.transcribe(
            audioPath: audioPath,
            outputPath: transcriptPath,
            language: language,
        )

        // Parse and return the transcript text
        return try transcriptionService.parseSRT(from: transcriptPath)
    }

    // MARK: - Helper Methods

    private func selectWorkspace() async throws {
        try await withCheckedThrowingContinuation { continuation in
            workspaceManager.selectWorkspace { result in
                switch result {
                case .success:
                    continuation.resume()
                case let .failure(error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }

    private func saveMetadata(_ metadata: [String: Any], withYouTubeId youtubeId: String, to folder: URL) throws {
        var metadataWithId = metadata
        metadataWithId["youtube_id"] = youtubeId

        let metadataPath = folder.appendingPathComponent("metadata.json")
        let data = try JSONSerialization.data(withJSONObject: metadataWithId, options: .prettyPrinted)
        try data.write(to: metadataPath)
    }

    func loadVideosFromWorkspace() -> [Video] {
        let videosData = workspaceManager.loadAllVideosFromWorkspace()

        return videosData.compactMap { folderName, metadata in
            guard let videoId = metadata["youtube_id"] as? String,
                  let title = metadata["title"] as? String,
                  let channel = metadata["channel"] as? String ?? metadata["uploader"] as? String
            else {
                return nil
            }

            let duration = metadata["duration"] as? Int ?? 0
            let thumbnail = metadata["thumbnail"] as? String ?? ""
            let url = metadata["webpage_url"] as? String ?? ""

            // Check which files exist
            let workspace = workspaceManager.workspaceURL!
            let videoFolder = workspace.appendingPathComponent(folderName)
            let videoExists = FileManager.default.fileExists(atPath: videoFolder.appendingPathComponent("video.mp4").path)
            let transcriptExists = FileManager.default.fileExists(atPath: videoFolder.appendingPathComponent("transcript.srt").path)

            var transcript = ""
            if transcriptExists {
                let transcriptPath = videoFolder.appendingPathComponent("transcript.srt")
                transcript = (try? transcriptionService.parseSRT(from: transcriptPath)) ?? ""
            }

            return Video(
                title: title,
                channel: channel,
                duration: ytdlpService.formatDuration(duration),
                thumbnailURL: thumbnail,
                videoURL: url,
                transcript: transcript,
                youtubeVideoId: videoId,
                youtubeMetadata: metadata,
                folderName: folderName,
                downloadStatus: videoExists ? .completed : .notStarted,
                transcriptionStatus: transcriptExists ? .completed : .notStarted,
            )
        }
    }
}
