//
//  VideoInfoSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoInfoSection: View {
    let video: Video
    @EnvironmentObject var viewModel: TransCubeViewModel
    @State private var isDownloading = false
    @State private var isTranscribing = false
    @State private var showLanguagePicker = false
    @State private var selectedLanguage = Locale.current.identifier

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(video.title)
                .font(.title)
                .fontWeight(.bold)

            HStack(spacing: 20) {
                Label(video.channel, systemImage: "person.circle")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Label(video.duration, systemImage: "clock")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()

                // Action buttons based on status
                HStack(spacing: 12) {
                    // Download button
                    if video.downloadStatus != .completed {
                        Button(action: downloadVideo) {
                            HStack {
                                if isDownloading {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                } else {
                                    Image(systemName: "arrow.down.circle")
                                }
                                Text("Download")
                            }
                        }
                        .disabled(isDownloading)
                    }

                    // Transcribe button
                    if video.downloadStatus == .completed, video.transcriptionStatus != .completed {
                        Button(action: { showLanguagePicker = true }) {
                            HStack {
                                if isTranscribing {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                } else {
                                    Image(systemName: "text.bubble")
                                }
                                Text("Transcribe")
                            }
                        }
                        .disabled(isTranscribing)
                    }

                    // Status indicators
                    if video.downloadStatus == .completed {
                        Label("Downloaded", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.caption)
                    }

                    if video.transcriptionStatus == .completed {
                        Label("Transcribed", systemImage: "text.badge.checkmark")
                            .foregroundColor(.green)
                            .font(.caption)
                    }
                }
            }

            // Progress indicator
            if case let .inProgress(progress) = video.downloadStatus {
                VStack(alignment: .leading, spacing: 4) {
                    ProgressView(value: progress / 100.0)
                    Text("Downloading: \(Int(progress))%")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $showLanguagePicker) {
            LanguagePickerView(selectedLanguage: $selectedLanguage) {
                transcribeVideo()
            }
        }
    }

    private func downloadVideo() {
        isDownloading = true
        Task {
            do {
                let processingService = VideoProcessingService.shared
                try await processingService.downloadVideo(video) { progress in
                    Task { @MainActor in
                        if let index = viewModel.store.videos.firstIndex(where: { $0.id == video.id }) {
                            viewModel.store.videos[index].downloadProgress = progress
                            viewModel.store.videos[index].downloadStatus = .inProgress(progress: progress.percentage)
                        }
                    }
                }

                await MainActor.run {
                    if let index = viewModel.store.videos.firstIndex(where: { $0.id == video.id }) {
                        viewModel.store.videos[index].downloadStatus = .completed
                    }
                    isDownloading = false
                }
            } catch {
                await MainActor.run {
                    isDownloading = false
                    viewModel.showError(error)
                }
            }
        }
    }

    private func transcribeVideo() {
        showLanguagePicker = false
        isTranscribing = true

        Task {
            do {
                let processingService = VideoProcessingService.shared
                let transcript = try await processingService.transcribeVideo(
                    video,
                    language: selectedLanguage,
                )

                await MainActor.run {
                    if let index = viewModel.store.videos.firstIndex(where: { $0.id == video.id }) {
                        viewModel.store.videos[index].transcript = transcript
                        viewModel.store.videos[index].transcriptionStatus = .completed
                        viewModel.store.videos[index].transcriptionLanguage = selectedLanguage
                    }
                    isTranscribing = false
                }
            } catch {
                await MainActor.run {
                    isTranscribing = false
                    viewModel.showError(error)
                }
            }
        }
    }
}

struct LanguagePickerView: View {
    @Binding var selectedLanguage: String
    let onConfirm: () -> Void
    @Environment(\.dismiss) var dismiss

    let languages = TranscriptionService.shared.getAvailableLanguages()

    var body: some View {
        VStack(spacing: 20) {
            Text("Select Transcription Language")
                .font(.headline)

            Picker("Language", selection: $selectedLanguage) {
                ForEach(languages, id: \.code) { language in
                    Text(language.name).tag(language.code)
                }
            }
            .pickerStyle(.menu)
            .frame(width: 300)

            HStack(spacing: 20) {
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.escape)

                Button("Transcribe") {
                    onConfirm()
                }
                .keyboardShortcut(.return)
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(30)
        .frame(width: 400, height: 200)
    }
}
