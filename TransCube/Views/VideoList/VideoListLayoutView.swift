//
//  VideoListLayoutView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoListLayoutView: View {
    let videos: [Video]
    @Binding var selectedItem: NavigationItem?

    var body: some View {
        LazyVStack(spacing: 1) {
            ForEach(videos) { video in
                VideoListItemView(video: video, selectedItem: $selectedItem)
                Divider()
            }
        }
        .padding()
    }
}
