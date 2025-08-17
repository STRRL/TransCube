//
//  WorkspaceManager.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import AppKit
import Combine
import Foundation

class WorkspaceManager: ObservableObject {
    static let shared = WorkspaceManager()

    @Published var workspaceURL: URL?

    private let workspaceKey = "TransCube.WorkspacePath"
    private let bookmarkKey = "TransCube.WorkspaceBookmark"

    private init() {
        loadWorkspace()
    }

    // MARK: - Public Methods

    func selectWorkspace(completion: @escaping (Result<URL, NSError>) -> Void) {
        DispatchQueue.main.async {
            let panel = NSOpenPanel()
            panel.title = "Select Workspace Folder"
            panel.message = "Choose a folder where TransCube will store downloaded videos"
            panel.prompt = "Select"
            panel.canCreateDirectories = true
            panel.canChooseFiles = false
            panel.canChooseDirectories = true
            panel.allowsMultipleSelection = false

            panel.begin { response in
                if response == .OK, let url = panel.url {
                    do {
                        try self.saveWorkspace(url)
                        self.workspaceURL = url
                        completion(.success(url))
                    } catch {
                        let nsError = NSError(
                            domain: "TransCube.FileSystem",
                            code: 0,
                            userInfo: [NSLocalizedDescriptionKey: "Failed to save workspace: \(error.localizedDescription)"],
                        )
                        completion(.failure(nsError))
                    }
                } else {
                    let nsError = NSError(
                        domain: "TransCube.FileSystem",
                        code: 0,
                        userInfo: [NSLocalizedDescriptionKey: "No folder selected"],
                    )
                    completion(.failure(nsError))
                }
            }
        }
    }

    func changeWorkspace(completion: @escaping (Result<URL, NSError>) -> Void) {
        selectWorkspace { result in
            switch result {
            case let .success(url):
                print("Workspace changed to: \(url.path)")
                completion(.success(url))
            case let .failure(error):
                completion(.failure(error))
            }
        }
    }

    func getVideoFolder(for videoTitle: String) -> URL? {
        guard let workspace = workspaceURL else { return nil }
        let sanitizedTitle = sanitizeFilename(videoTitle)
        return workspace.appendingPathComponent(sanitizedTitle)
    }

    func createVideoFolder(for videoTitle: String) throws -> URL {
        guard let workspace = workspaceURL else {
            throw NSError(
                domain: "TransCube.FileSystem",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Workspace not selected"],
            )
        }

        let sanitizedTitle = sanitizeFilename(videoTitle)
        let videoFolder = workspace.appendingPathComponent(sanitizedTitle)

        if !FileManager.default.fileExists(atPath: videoFolder.path) {
            try FileManager.default.createDirectory(at: videoFolder, withIntermediateDirectories: true)
        }

        return videoFolder
    }

    func checkForDuplicateYouTubeID(_ youtubeID: String) -> Bool {
        guard let workspace = workspaceURL else { return false }

        do {
            let contents = try FileManager.default.contentsOfDirectory(
                at: workspace,
                includingPropertiesForKeys: [.isDirectoryKey],
            )

            for folderURL in contents {
                let metadataURL = folderURL.appendingPathComponent("metadata.json")
                if FileManager.default.fileExists(atPath: metadataURL.path) {
                    if let data = try? Data(contentsOf: metadataURL),
                       let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                       let existingID = json["youtube_id"] as? String,
                       existingID == youtubeID
                    {
                        return true
                    }
                }
            }
        } catch {
            print("Error checking for duplicates: \(error)")
        }

        return false
    }

    func loadAllVideosFromWorkspace() -> [(folderName: String, metadata: [String: Any])] {
        guard let workspace = workspaceURL else { return [] }

        var videos: [(String, [String: Any])] = []

        do {
            let contents = try FileManager.default.contentsOfDirectory(
                at: workspace,
                includingPropertiesForKeys: [.isDirectoryKey],
            )

            for folderURL in contents {
                let metadataURL = folderURL.appendingPathComponent("metadata.json")
                if FileManager.default.fileExists(atPath: metadataURL.path) {
                    if let data = try? Data(contentsOf: metadataURL),
                       let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
                    {
                        videos.append((folderURL.lastPathComponent, json))
                    }
                }
            }
        } catch {
            print("Error loading videos from workspace: \(error)")
        }

        return videos
    }

    // MARK: - Private Methods

    private func sanitizeFilename(_ filename: String) -> String {
        let invalidCharacters = CharacterSet(charactersIn: "/\\:*?\"<>|")
        var sanitized = filename.components(separatedBy: invalidCharacters).joined(separator: "")
        sanitized = sanitized.replacingOccurrences(of: " ", with: "_")

        // Limit to 200 characters
        if sanitized.count > 200 {
            let index = sanitized.index(sanitized.startIndex, offsetBy: 200)
            sanitized = String(sanitized[..<index])
        }

        return sanitized.isEmpty ? "untitled" : sanitized
    }

    private func saveWorkspace(_ url: URL) throws {
        // Save the path
        UserDefaults.standard.set(url.path, forKey: workspaceKey)

        // Create and save security-scoped bookmark
        let bookmarkData = try url.bookmarkData(
            options: .withSecurityScope,
            includingResourceValuesForKeys: nil,
            relativeTo: nil,
        )
        UserDefaults.standard.set(bookmarkData, forKey: bookmarkKey)
    }

    private func loadWorkspace() {
        guard let bookmarkData = UserDefaults.standard.data(forKey: bookmarkKey) else { return }

        do {
            var isStale = false
            let url = try URL(
                resolvingBookmarkData: bookmarkData,
                options: .withSecurityScope,
                relativeTo: nil,
                bookmarkDataIsStale: &isStale,
            )

            if url.startAccessingSecurityScopedResource() {
                workspaceURL = url
            }
        } catch {
            print("Failed to load workspace: \(error)")
        }
    }
}
