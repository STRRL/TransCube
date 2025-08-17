//
//  TransCubeViewModel.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Combine
import Foundation
import SwiftUI

// MARK: - Current Video Being Added

struct CurrentVideoMetadata {
    var url: String = ""
    var title: String = ""
    var channel: String = ""
    var duration: String = ""
    var description: String = ""
    var isProcessing: Bool = false
    var showMetadata: Bool = false

    mutating func reset() {
        url = ""
        title = ""
        channel = ""
        duration = ""
        description = ""
        isProcessing = false
        showMetadata = false
    }
}

class TransCubeViewModel: ObservableObject {
    @Published var store: VideoStore
    @Published var selectedItem: NavigationItem?

    // Search state (unified for both sidebar and video list)
    @Published var searchText = ""

    // UI states
    @Published var isChannelsExpanded = true
    @Published var viewMode: ViewMode = .grid

    // Current video being added
    @Published var currentVideo = CurrentVideoMetadata()

    // Services
    private let processingService = VideoProcessingService.shared
    private let workspaceManager = WorkspaceManager.shared
    
    // Workspace URL tracking
    @Published var hasWorkspaceSetup: Bool = false
    
    private var cancellables = Set<AnyCancellable>()

    init() {
        store = VideoStore()
        
        // Subscribe to workspace changes
        workspaceManager.$workspaceURL
            .map { $0 != nil }
            .assign(to: &$hasWorkspaceSetup)
        
        loadVideosFromWorkspace()

        // Check dependencies on launch
        DependencyChecker.checkOnLaunch()
    }
    
    func selectWorkspace() {
        workspaceManager.selectWorkspace { result in
            switch result {
            case .success(_):
                DispatchQueue.main.async { [weak self] in
                    self?.loadVideosFromWorkspace()
                }
            case .failure(let error):
                DispatchQueue.main.async { [weak self] in
                    self?.showError(error)
                }
            }
        }
    }

    // MARK: - Computed Properties

    var allChannels: [String] {
        store.allChannels
    }

    var allVideosCount: Int {
        store.videos.count
    }

    func videosForChannel(_ channel: String) -> [Video] {
        store.videosForChannel(channel)
    }

    func videoCountForChannel(_ channel: String) -> Int {
        store.videosForChannel(channel).count
    }

    // MARK: - Video List Logic

    func filteredVideos(for channel: String?) -> [Video] {
        let channelVideos = channel == nil ? store.videos : store.videosForChannel(channel!)

        if searchText.isEmpty {
            return channelVideos
        }
        return channelVideos.filter { video in
            video.title.localizedCaseInsensitiveContains(searchText) ||
                video.channel.localizedCaseInsensitiveContains(searchText)
        }
    }

    // MARK: - Add Video Logic

    func fetchVideoMetadata() {
        guard !currentVideo.url.isEmpty else { return }

        currentVideo.isProcessing = true

        Task {
            do {
                let video = try await processingService.processNewVideo(
                    url: currentVideo.url,
                ) { _ in
                    // Progress updates if needed
                }

                await MainActor.run {
                    currentVideo.title = video.title
                    currentVideo.channel = video.channel
                    currentVideo.duration = video.duration
                    currentVideo.description = video.youtubeMetadata?["description"] as? String ?? ""
                    currentVideo.showMetadata = true
                    currentVideo.isProcessing = false
                }
            } catch {
                await MainActor.run {
                    currentVideo.isProcessing = false
                    // Show error alert
                    showError(error)
                }
            }
        }
    }

    func downloadVideo() {
        Task {
            do {
                // Create video object first
                let video = try await processingService.processNewVideo(
                    url: currentVideo.url,
                ) { _ in
                    // Progress updates
                }

                await MainActor.run {
                    store.videos.append(video)
                }

                // Start download
                try await processingService.downloadVideo(video) { progress in
                    Task { @MainActor [weak self] in
                        guard let self else { return }
                        // Update progress in UI
                        if let index = store.videos.firstIndex(where: { $0.id == video.id }) {
                            store.videos[index].downloadProgress = progress
                            store.videos[index].downloadStatus = .inProgress(progress: progress.percentage)
                        }
                    }
                }

                await MainActor.run {
                    // Mark as completed
                    if let index = store.videos.firstIndex(where: { $0.id == video.id }) {
                        store.videos[index].downloadStatus = .completed
                    }
                    resetAddVideoForm()
                }
            } catch {
                await MainActor.run {
                    showError(error)
                }
            }
        }
    }

    func resetAddVideoForm() {
        currentVideo.reset()
    }

    func showError(_ error: Error) {
        let nsError = error as NSError
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "Error"
            alert.informativeText = nsError.localizedDescription
            alert.alertStyle = .warning
            alert.addButton(withTitle: "OK")
            alert.runModal()
        }
    }

    private func loadVideosFromWorkspace() {
        let videos = processingService.loadVideosFromWorkspace()
        store.videos = videos
    }
}
