//
//  TranscriptionService.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Foundation

class TranscriptionService {
    static let shared = TranscriptionService()

    private init() {}

    private func getYapPath() -> String {
        if FileManager.default.fileExists(atPath: "/opt/homebrew/bin/yap") {
            return "/opt/homebrew/bin/yap"
        } else if FileManager.default.fileExists(atPath: "/usr/local/bin/yap") {
            return "/usr/local/bin/yap"
        }
        return "/opt/homebrew/bin/yap"
    }
    
    func transcribe(
        audioPath: URL,
        outputPath: URL,
        language: String? = nil,
    ) async throws {
        let locale = language ?? Locale.current.identifier

        let process = Process()
        process.executableURL = URL(fileURLWithPath: getYapPath())
        process.arguments = [
            "transcribe",
            "--locale", locale,
            "--srt",
            "--output-file", outputPath.path,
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
                domain: "TransCube.Transcription",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Transcription failed with exit code: \(process.terminationStatus)"],
            )
        }
    }

    func parseSRT(from path: URL) throws -> String {
        let content = try String(contentsOf: path, encoding: .utf8)

        // Parse SRT format and extract just the text
        var transcriptText = ""
        let blocks = content.components(separatedBy: "\n\n")

        for block in blocks {
            let lines = block.components(separatedBy: .newlines)
            // Skip index and timestamp lines, concatenate text lines
            if lines.count >= 3 {
                let textLines = lines.dropFirst(2) // Skip index and timestamp
                transcriptText += textLines.joined(separator: " ") + " "
            }
        }

        return transcriptText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    func getAvailableLanguages() -> [(code: String, name: String)] {
        // Common language codes for transcription
        [
            ("en-US", "English (US)"),
            ("en-GB", "English (UK)"),
            ("zh-CN", "Chinese (Simplified)"),
            ("zh-TW", "Chinese (Traditional)"),
            ("ja-JP", "Japanese"),
            ("ko-KR", "Korean"),
            ("es-ES", "Spanish"),
            ("fr-FR", "French"),
            ("de-DE", "German"),
            ("it-IT", "Italian"),
            ("pt-BR", "Portuguese (Brazil)"),
            ("ru-RU", "Russian"),
            ("ar-SA", "Arabic"),
            ("hi-IN", "Hindi"),
        ]
    }
}
