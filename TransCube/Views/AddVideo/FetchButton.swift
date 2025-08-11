//
//  FetchButton.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct FetchButton: View {
    let isProcessing: Bool
    let isDisabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            if isProcessing {
                ProgressView()
                    .scaleEffect(0.8)
                    .frame(width: 16, height: 16)
            } else {
                Text("Fetch Info")
            }
        }
        .disabled(isDisabled)
    }
}
