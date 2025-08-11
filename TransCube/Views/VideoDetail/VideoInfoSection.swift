//
//  VideoInfoSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoInfoSection: View {
    let video: Video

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

                Label(video.category.rawValue, systemImage: video.category.icon)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()
            }
        }
        .padding(.horizontal)
    }
}
