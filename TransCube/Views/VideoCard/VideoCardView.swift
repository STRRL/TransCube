//
//  VideoCardView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoCardView: View {
    let video: Video
    @Binding var selectedItem: NavigationItem?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VideoThumbnailView(video: video)

            VideoCardInfoView(video: video)
        }
        .padding(12)
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(8)
        .onTapGesture {
            selectedItem = .video(video)
        }
    }
}
