//
//  TranscriptView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct TranscriptView: View {
    let transcript: String

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Transcript")
                    .font(.headline)

                Spacer()

                Button(action: {}) {
                    Label("Copy", systemImage: "doc.on.doc")
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(transcript.components(separatedBy: "\n\n"), id: \.self) { paragraph in
                        TranscriptParagraph(text: paragraph, timestamp: randomTimestamp())
                    }
                }
            }
            .frame(maxHeight: 400)
        }
    }

    private func randomTimestamp() -> String {
        let minutes = Int.random(in: 0 ... 45)
        let seconds = Int.random(in: 0 ... 59)
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
