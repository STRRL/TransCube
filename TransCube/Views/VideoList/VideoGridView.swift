//
//  VideoGridView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoGridView: View {
    let videos: [Video]
    @Binding var selectedItem: NavigationItem?

    var body: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.adaptive(minimum: 240, maximum: 300), spacing: 15, alignment: .top),
            ], alignment: .center, spacing: 15) {
                ForEach(videos) { video in
                    VideoCardView(video: video, selectedItem: $selectedItem)
                }
            }
            .padding()
        }
    }
}
