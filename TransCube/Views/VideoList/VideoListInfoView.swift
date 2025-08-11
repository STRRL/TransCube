//
//  VideoListInfoView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoListInfoView: View {
    let video: Video

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(video.title)
                .font(.headline)
                .lineLimit(1)

            HStack {
                Text(video.channel)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text("•")
                    .foregroundColor(.secondary)

                Text(video.duration)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}
