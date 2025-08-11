//
//  ActionButtonsRow.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct ActionButtonsRow: View {
    let onDownload: () -> Void
    let onCancel: () -> Void

    var body: some View {
        HStack(spacing: 15) {
            Button(action: onDownload) {
                Label("Download & Process", systemImage: "arrow.down.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)

            Button("Cancel", action: onCancel)
                .controlSize(.large)
                .buttonStyle(.bordered)
        }
    }
}
