//
//  SummaryView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct SummaryView: View {
    let summary: String

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("AI Summary")
                    .font(.headline)

                Spacer()

                Button(action: {}) {
                    Label("Regenerate", systemImage: "arrow.clockwise")
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
            }

            Text(summary)
                .font(.body)
                .lineSpacing(8)

            Divider()

            VStack(alignment: .leading, spacing: 10) {
                Text("Key Points")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                ForEach(["Main topic discussed", "Important concepts covered", "Practical applications mentioned"], id: \.self) { point in
                    HStack(alignment: .top) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.accentColor)
                            .font(.caption)
                        Text(point)
                            .font(.body)
                    }
                }
            }
        }
    }
}
