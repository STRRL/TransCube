//
//  ContentView.swift
//  TransCube
//
//  Created by Zhiqiang ZHOU on 2025-08-10.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TransCubeViewModel()
    @State private var columnVisibility = NavigationSplitViewVisibility.all

    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            SidebarView(selectedItem: $viewModel.selectedItem, videoStore: viewModel.store)
                .environmentObject(viewModel)
        } detail: {
            DetailView(selectedItem: $viewModel.selectedItem, videoStore: viewModel.store)
                .environmentObject(viewModel)
        }
        .navigationSplitViewStyle(.balanced)
    }
}

#Preview {
    ContentView()
        .frame(width: 1200, height: 800)
}
