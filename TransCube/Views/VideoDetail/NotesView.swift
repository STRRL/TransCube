//
//  NotesView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct NotesView: View {
    @State private var notesText = "Add your notes here..."

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Your Notes")
                    .font(.headline)

                Spacer()

                Button(action: {}) {
                    Label("Save", systemImage: "square.and.arrow.down")
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
            }

            TextEditor(text: $notesText)
                .font(.body)
                .frame(minHeight: 200)
                .background(Color(NSColor.textBackgroundColor))
                .cornerRadius(6)
        }
    }
}
