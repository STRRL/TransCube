//
//  MetadataGroupBox.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct MetadataGroupBox: View {
    let title: String
    let channel: String
    let duration: String
    let description: String

    var body: some View {
        GroupBox {
            VStack(alignment: .leading, spacing: 12) {
                MetadataRow(label: "Title", value: title)
                MetadataRow(label: "Channel", value: channel)
                MetadataRow(label: "Duration", value: duration)

                DescriptionSection(description: description)
            }
            .padding(.vertical, 5)
        }
    }
}
