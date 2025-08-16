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
        VStack(alignment: .leading, spacing: 12) {
            Text("Description")
                .font(.headline)

            Text(video.summary.isEmpty ? "No description available." : video.summary)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(4)

            Spacer()
        }
        .padding(.top, 8)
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
