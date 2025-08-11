//
//  VideoMetadataSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoMetadataSection: View {
    let title: String
    let channel: String
    let duration: String
    let description: String
    let onDownload: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Divider()

            Text("Video Metadata")
                .font(.headline)

            MetadataGroupBox(
                title: title,
                channel: channel,
                duration: duration,
                description: description,
            )

            ActionButtonsRow(
                onDownload: onDownload,
                onCancel: onCancel,
            )
        }
    }
}
