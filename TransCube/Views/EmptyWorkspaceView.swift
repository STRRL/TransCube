//
//  EmptyWorkspaceView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-17.
//

import SwiftUI

struct EmptyWorkspaceView: View {
    @EnvironmentObject var viewModel: TransCubeViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "folder.badge.plus")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
            
            Text("Welcome to TransCube")
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Text("To get started, please select a workspace folder where TransCube will store downloaded videos and transcripts.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 400)
            
            Button(action: {
                viewModel.selectWorkspace()
            }) {
                Label("Select Workspace Folder", systemImage: "folder")
                    .frame(minWidth: 200)
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(NSColor.windowBackgroundColor))
    }
}

#Preview {
    EmptyWorkspaceView()
        .environmentObject(TransCubeViewModel())
}