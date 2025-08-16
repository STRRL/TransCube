//
//  InspectorView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct InspectorView: View {
    @EnvironmentObject var viewModel: TransCubeViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Chat content
            if let selectedItem = viewModel.selectedItem,
               case let .video(video) = selectedItem
            {
                ChatsView(video: video)
            } else {
                // No selection state
                VStack(spacing: 12) {
                    Image(systemName: "bubble.left.and.bubble.right")
                        .font(.system(size: 48))
                        .foregroundColor(.secondary.opacity(0.5))

                    Text("No Video Selected")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    Text("Select a video to start chatting")
                        .font(.subheadline)
                        .foregroundColor(.secondary.opacity(0.8))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            }
        }
        .frame(minWidth: 250, idealWidth: 350)
        .background(Color(NSColor.windowBackgroundColor))
    }
}

#Preview {
    InspectorView()
        .environmentObject(TransCubeViewModel())
        .frame(width: 300, height: 600)
}
