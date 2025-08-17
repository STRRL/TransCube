//
//  SidebarView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct SidebarView: View {
    @EnvironmentObject var viewModel: TransCubeViewModel

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)
                    .font(.system(size: 14))

                TextField("Search", text: $viewModel.searchText)
                    .textFieldStyle(.plain)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .background(Color(NSColor.textBackgroundColor))
            .cornerRadius(6)
            .overlay(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(Color(NSColor.separatorColor), lineWidth: 0.5),
            )
            .padding(12)

            List(selection: $viewModel.selectedItem) {
                Section {
                    Button(action: {
                        viewModel.selectedItem = .addNew
                    }) {
                        Label("Add New Video", systemImage: "plus.circle.fill")
                            .font(.headline)
                    }
                    .buttonStyle(.plain)
                    .padding(.vertical, 4)
                }

                NavigationLink(value: NavigationItem.allVideos) {
                    HStack {
                        Text("All Videos")
                        Spacer()
                        Text("\(viewModel.allVideosCount)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 2)

                Section(isExpanded: $viewModel.isChannelsExpanded) {
                    ForEach(viewModel.allChannels, id: \.self) { channel in
                        NavigationLink(value: NavigationItem.channel(channel)) {
                            HStack {
                                Text(channel)
                                Spacer()
                                Text("\(viewModel.videoCountForChannel(channel))")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                } header: {
                    Text("By Channel")
                        .font(.headline)
                }
            }
            .listStyle(.sidebar)
            .frame(minWidth: 280)
        }
    }
}

#Preview {
    NavigationSplitView {
        SidebarView()
            .environmentObject(TransCubeViewModel())
    } detail: {
        Text("Select a video")
    }
    .frame(width: 1000, height: 700)
}
