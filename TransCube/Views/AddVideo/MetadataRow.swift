//
//  MetadataRow.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct MetadataRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 80, alignment: .leading)
            Text(value)
                .font(.body)
                .fontWeight(.medium)
        }
    }
}
