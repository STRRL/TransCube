//
//  TranscriptParagraph.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct TranscriptParagraph: View {
    let text: String
    let timestamp: String
    @State private var isHovered = false

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(timestamp)
                .font(.caption)
                .monospacedDigit()
                .foregroundColor(.blue)
                .frame(width: 50)
                .onTapGesture {
                    // TODO: Implement timestamp navigation
                }

            Text(text)
                .font(.body)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(8)
        .background(isHovered ? Color(NSColor.selectedContentBackgroundColor).opacity(0.1) : Color.clear)
        .cornerRadius(6)
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovered = hovering
            }
        }
    }
}
