//
//  VideoListItemView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoListItemView: View {
    let video: Video
    @Binding var selectedItem: NavigationItem?
    @State private var isHovered = false

    var body: some View {
        HStack(spacing: 15) {
            VideoListThumbnailView()

            VideoListInfoView(video: video)

            Spacer()
        }
        .padding()
        .background(isHovered ? Color(NSColor.selectedContentBackgroundColor).opacity(0.1) : Color.clear)
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovered = hovering
            }
        }
        .onTapGesture {
            selectedItem = .video(video)
        }
    }
}
