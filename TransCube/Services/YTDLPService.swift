//
//  YTDLPService.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Combine
import Foundation

class YTDLPService: ObservableObject {
    static let shared = YTDLPService()

    @Published var currentProgress: DownloadProgress = .init()
    private var progressSubject = PassthroughSubject<DownloadProgress, Never>()
    private var activeProcess: Process?

    private init() {}

    // MARK: - Public Methods

    func validateYouTubeURL(_ urlString: String) -> Bool {
        guard let url = URL(string: urlString) else { return false }
        let host = url.host?.lowercased() ?? ""
        return host.contains("youtube.com") || host.contains("youtu.be")
    }

    private func getYTDLPPath() -> String {
        // Check for Apple Silicon homebrew first
        if FileManager.default.fileExists(atPath: "/opt/homebrew/bin/yt-dlp") {
            return "/opt/homebrew/bin/yt-dlp"
        }
        // Fall back to Intel Mac homebrew location
        else if FileManager.default.fileExists(atPath: "/usr/local/bin/yt-dlp") {
            return "/usr/local/bin/yt-dlp"
        }
        // Default to Apple Silicon path
        return "/opt/homebrew/bin/yt-dlp"
    }
    
    func fetchMetadata(for urlString: String) async throws -> [String: Any] {
        guard validateYouTubeURL(urlString) else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Invalid YouTube URL"],
            )
        }

        let ytdlpPath = getYTDLPPath()
        
        // Check if file exists and is executable
        let fileManager = FileManager.default
        guard fileManager.fileExists(atPath: ytdlpPath) else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "yt-dlp not found at: \(ytdlpPath)"],
            )
        }
        
        // Check if file is executable
        guard fileManager.isExecutableFile(atPath: ytdlpPath) else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "yt-dlp is not executable at: \(ytdlpPath)"],
            )
        }

        let process = Process()
        process.executableURL = URL(fileURLWithPath: ytdlpPath)
        process.arguments = ["--dump-json", "--no-playlist", urlString]

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()

        do {
            try process.run()
        } catch {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Failed to launch yt-dlp: \(error.localizedDescription)\nPath: \(ytdlpPath)"],
            )
        }
        
        process.waitUntilExit()

        if process.terminationStatus != 0 {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Failed to fetch video metadata"],
            )
        }

        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Invalid metadata format"],
            )
        }

        return json
    }

    func extractVideoInfo(from metadata: [String: Any]) -> (id: String, title: String, channel: String, duration: Int, thumbnail: String)? {
        guard let videoId = metadata["id"] as? String,
              let title = metadata["title"] as? String,
              let channel = metadata["channel"] as? String ?? metadata["uploader"] as? String
        else {
            return nil
        }

        let duration = metadata["duration"] as? Int ?? 0
        let thumbnail = metadata["thumbnail"] as? String ?? ""

        return (id: videoId, title: title, channel: channel, duration: duration, thumbnail: thumbnail)
    }

    func downloadVideo(
        url: String,
        to folder: URL,
        progressHandler: @escaping (DownloadProgress) -> Void,
    ) async throws {
        guard validateYouTubeURL(url) else {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Invalid YouTube URL"],
            )
        }

        let outputPath = folder.appendingPathComponent("video.%(ext)s").path

        let process = Process()
        process.executableURL = URL(fileURLWithPath: getYTDLPPath())
        process.arguments = [
            "-f", "bestvideo[height<=1080]+bestaudio/best[height<=1080]",
            "--merge-output-format", "mp4",
            "--write-thumbnail",
            "--convert-thumbnails", "jpg",
            "--progress",
            "--newline",
            "-o", outputPath,
            "--no-playlist",
            url,
        ]

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()

        // Store process for potential cancellation
        activeProcess = process

        // Setup progress monitoring
        let outputHandle = pipe.fileHandleForReading
        outputHandle.readabilityHandler = { handle in
            let data = handle.availableData
            guard !data.isEmpty else { return }

            if let output = String(data: data, encoding: .utf8) {
                let progress = self.parseProgress(from: output)
                DispatchQueue.main.async {
                    self.currentProgress = progress
                    progressHandler(progress)
                }
            }
        }

        try process.run()

        await withCheckedContinuation { continuation in
            process.terminationHandler = { _ in
                outputHandle.readabilityHandler = nil
                continuation.resume()
            }
        }

        activeProcess = nil

        if process.terminationStatus != 0 {
            throw NSError(
                domain: "TransCube.Download",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Download failed with exit code: \(process.terminationStatus)"],
            )
        }
    }

    func cancelDownload() {
        activeProcess?.terminate()
        activeProcess = nil
    }

    // MARK: - Private Methods

    private func parseProgress(from output: String) -> DownloadProgress {
        var progress = DownloadProgress()

        // Parse yt-dlp progress output
        // Format: [download]  45.2% of 102.3MiB at  1.2MiB/s ETA 00:45
        let lines = output.components(separatedBy: .newlines)

        for line in lines {
            if line.contains("[download]"), line.contains("%") {
                // Extract percentage
                if let percentRange = line.range(of: #"\d+\.?\d*%"#, options: .regularExpression) {
                    let percentString = String(line[percentRange]).replacingOccurrences(of: "%", with: "")
                    progress.percentage = Double(percentString) ?? 0.0
                }

                // Extract speed
                if let speedRange = line.range(of: #"\d+\.?\d*[KMG]iB/s"#, options: .regularExpression) {
                    progress.speed = String(line[speedRange])
                }

                // Extract ETA
                if let etaRange = line.range(of: #"ETA \d+:\d+"#, options: .regularExpression) {
                    let etaString = String(line[etaRange]).replacingOccurrences(of: "ETA ", with: "")
                    progress.timeRemaining = etaString
                }

                // Extract sizes
                if let sizeMatch = line.range(of: #"of \d+\.?\d*[KMG]iB"#, options: .regularExpression) {
                    let totalSizeString = String(line[sizeMatch]).replacingOccurrences(of: "of ", with: "")
                    progress.totalSize = totalSizeString

                    // Calculate downloaded size
                    if progress.percentage > 0 {
                        progress.downloadedSize = "\(String(format: "%.1f", progress.percentage))% downloaded"
                    }
                }
            }
        }

        return progress
    }

    func formatDuration(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let secs = seconds % 60

        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, secs)
        } else {
            return String(format: "%d:%02d", minutes, secs)
        }
    }
}
