//
//  DescriptionSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct DescriptionSection: View {
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Description")
                .font(.caption)
                .foregroundColor(.secondary)
            Text(description)
                .font(.body)
                .lineLimit(3)
        }
    }
}
