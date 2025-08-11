//
//  AddVideoHeaderView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct AddVideoHeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Add New Video")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Enter a YouTube URL to download and transcribe")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding(.bottom)
    }
}
