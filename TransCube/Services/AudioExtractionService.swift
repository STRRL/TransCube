//
//  AudioExtractionService.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Foundation

class AudioExtractionService {
    static let shared = AudioExtractionService()

    private init() {}

    private func getFFmpegPath() -> String {
        if FileManager.default.fileExists(atPath: "/opt/homebrew/bin/ffmpeg") {
            return "/opt/homebrew/bin/ffmpeg"
        } else if FileManager.default.fileExists(atPath: "/usr/local/bin/ffmpeg") {
            return "/usr/local/bin/ffmpeg"
        }
        return "/opt/homebrew/bin/ffmpeg"
    }
    
    func extractAudio(from videoPath: URL, to audioPath: URL) async throws {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: getFFmpegPath())
        process.arguments = [
            "-i", videoPath.path,
            "-acodec", "mp3",
            "-ab", "192k",
            "-y", // Overwrite output file if exists
            audioPath.path,
        ]

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe

        try process.run()

        await withCheckedContinuation { continuation in
            process.terminationHandler = { _ in
                continuation.resume()
            }
        }

        if process.terminationStatus != 0 {
            throw NSError(
                domain: "TransCube.AudioExtraction",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Audio extraction failed with exit code: \(process.terminationStatus)"],
            )
        }
    }
}
