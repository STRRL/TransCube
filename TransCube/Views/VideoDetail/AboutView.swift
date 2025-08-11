//
//  AboutView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct AboutView: View {
    let video: Video

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Video Title and Channel
            VStack(alignment: .leading, spacing: 8) {
                Text(video.title)
                    .font(.title2)
                    .fontWeight(.semibold)

                HStack {
                    Text(video.channel)
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("•")
                        .foregroundColor(.secondary)

                    Text(formatDuration(video.duration))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            Divider()

            // Video Information
            VStack(alignment: .leading, spacing: 16) {
                InfoRow(label: "Channel", value: video.channel)
                InfoRow(label: "Duration", value: video.duration)
                InfoRow(label: "Added", value: formatDate(video.addedDate))
                InfoRow(label: "Video URL", value: video.videoURL, isLink: true)
            }

            Divider()

            // Description/Summary
            VStack(alignment: .leading, spacing: 8) {
                Text("Description")
                    .font(.headline)

                Text(video.summary.isEmpty ? "No description available." : video.summary)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineSpacing(4)
            }

            Spacer()
        }
    }

    private func formatDuration(_ duration: String) -> String {
        // Convert duration to more readable format if needed
        duration
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    var isLink: Bool = false

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.secondary)
                .frame(width: 80, alignment: .leading)

            if isLink {
                Link(destination: URL(string: value) ?? URL(string: "https://example.com")!) {
                    Text(value)
                        .font(.system(size: 13))
                        .foregroundColor(.accentColor)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
                .buttonStyle(.plain)
                .onHover { hovering in
                    if hovering {
                        NSCursor.pointingHand.push()
                    } else {
                        NSCursor.pop()
                    }
                }
            } else {
                Text(value)
                    .font(.system(size: 13))
                    .foregroundColor(.primary)
            }

            Spacer()
        }
    }
}

#Preview {
    AboutView(video: Video(
        title: "Sample Video Title",
        channel: "Apple Developer",
        duration: "45:32",
        thumbnailURL: "https://example.com/thumb.jpg",
        videoURL: "https://youtube.com/watch?v=example",
        addedDate: Date(),
        transcript: "Sample transcript",
        summary: "This is a sample video summary that describes what the video is about.",
    ))
    .frame(width: 600, height: 400)
    .padding()
}
