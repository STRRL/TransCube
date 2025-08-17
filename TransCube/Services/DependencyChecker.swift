//
//  DependencyChecker.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import AppKit
import Foundation

enum DependencyChecker {
    enum Tool: String, CaseIterable {
        case ytdlp = "yt-dlp"
        case ffmpeg
        case yap

        var displayName: String {
            switch self {
            case .ytdlp: "yt-dlp"
            case .ffmpeg: "FFmpeg"
            case .yap: "yap"
            }
        }

        var installCommand: String {
            "brew install \(rawValue)"
        }

        var binaryPath: String {
            // Check both Apple Silicon and Intel paths
            let appleSlliconPath = "/opt/homebrew/bin/\(rawValue)"
            let intelPath = "/usr/local/bin/\(rawValue)"
            
            if FileManager.default.fileExists(atPath: appleSlliconPath) {
                return appleSlliconPath
            } else if FileManager.default.fileExists(atPath: intelPath) {
                return intelPath
            }
            // Default to Apple Silicon path
            return appleSlliconPath
        }
    }

    struct CheckResult {
        let tool: Tool
        let isInstalled: Bool
        let version: String?
    }

    static func checkAllDependencies() -> [CheckResult] {
        Tool.allCases.map { tool in
            checkTool(tool)
        }
    }

    static func checkTool(_ tool: Tool) -> CheckResult {
        let fileManager = FileManager.default
        let isInstalled = fileManager.fileExists(atPath: tool.binaryPath)

        var version: String?
        if isInstalled {
            version = getToolVersion(tool)
        }

        return CheckResult(tool: tool, isInstalled: isInstalled, version: version)
    }

    static func showMissingDependenciesAlert(missing: [Tool]) {
        guard !missing.isEmpty else { return }

        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "Missing Dependencies"

            let missingList = missing.map { "• \($0.displayName)" }.joined(separator: "\n")
            let installCommands = missing.map(\.installCommand).joined(separator: "\n")

            alert.informativeText = """
            The following tools are required but not found:

            \(missingList)

            Please install them using Homebrew:
            \(installCommands)
            """

            alert.alertStyle = .warning
            alert.addButton(withTitle: "OK")
            alert.addButton(withTitle: "Copy Commands")

            let response = alert.runModal()
            if response == .alertSecondButtonReturn {
                let pasteboard = NSPasteboard.general
                pasteboard.clearContents()
                pasteboard.setString(installCommands, forType: .string)
            }
        }
    }

    static func checkOnLaunch() {
        // First check for Full Disk Access if needed
        FullDiskAccessHelper.checkAndPromptIfNeeded()
        
        let results = checkAllDependencies()
        let missing = results.filter { !$0.isInstalled }.map(\.tool)

        if !missing.isEmpty {
            // Check if it's a permission issue vs actually missing
            let homebrewExists = FileManager.default.fileExists(atPath: "/opt/homebrew") || 
                               FileManager.default.fileExists(atPath: "/usr/local/Homebrew")
            
            if homebrewExists && !FullDiskAccessHelper.hasFullDiskAccess() {
                // It's likely a permission issue, not missing tools
                if DevelopmentHelper.isRunningFromXcode {
                    // Show development-specific help
                    DevelopmentHelper.showDevelopmentPermissionsInfo()
                } else {
                    // Show regular Full Disk Access prompt
                    FullDiskAccessHelper.promptForFullDiskAccess()
                }
            } else {
                // Tools are actually missing
                showMissingDependenciesAlert(missing: missing)
            }
        } else {
            print("All dependencies found:")
            for result in results {
                print("  ✓ \(result.tool.displayName): \(result.version ?? "unknown version")")
            }
        }
    }

    private static func getToolVersion(_ tool: Tool) -> String? {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: tool.binaryPath)

        switch tool {
        case .ytdlp:
            process.arguments = ["--version"]
        case .ffmpeg:
            process.arguments = ["-version"]
        case .yap:
            process.arguments = ["--version"]
        }

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()

        do {
            try process.run()
            process.waitUntilExit()

            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            let output = String(data: data, encoding: .utf8)?
                .trimmingCharacters(in: .whitespacesAndNewlines)

            // Extract just the version number from the first line
            return output?.components(separatedBy: .newlines).first
        } catch {
            return nil
        }
    }
}
