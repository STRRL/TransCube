//
//  URLInputSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct URLInputSection: View {
    @Binding var youtubeURL: String
    let isProcessing: Bool
    let onFetch: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Label("YouTube URL", systemImage: "link")
                .font(.headline)

            HStack {
                TextField("https://youtube.com/watch?v=...", text: $youtubeURL)
                    .textFieldStyle(.roundedBorder)
                    .disabled(isProcessing)

                FetchButton(
                    isProcessing: isProcessing,
                    isDisabled: youtubeURL.isEmpty || isProcessing,
                    action: onFetch,
                )
            }
        }
    }
}
