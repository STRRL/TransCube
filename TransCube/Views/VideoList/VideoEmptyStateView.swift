//
//  VideoEmptyStateView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoEmptyStateView: View {
    let searchText: String

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "video.slash")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            Text("No videos found")
                .font(.title2)
                .foregroundColor(.secondary)
            if !searchText.isEmpty {
                Text("Try adjusting your search")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
