//
//  ContentView.swift
//  TransCube
//
//  Created by Zhiqiang ZHOU on 2025-08-10.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var videoStore = VideoStore()
    @State private var selectedItem: NavigationItem? = .category(.all)

    var body: some View {
        NavigationSplitView {
            SidebarView(selectedItem: $selectedItem, videoStore: videoStore)
        } detail: {
            DetailView(selectedItem: $selectedItem, videoStore: videoStore)
        }
        .navigationSplitViewStyle(.balanced)
    }
}

#Preview {
    ContentView()
        .frame(width: 1200, height: 800)
}
