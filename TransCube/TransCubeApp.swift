//
//  TransCubeApp.swift
//  TransCube
//
//  Created by Zhiqiang ZHOU on 2025-08-10.
//

import SwiftUI

@main
struct TransCubeApp: App {
    init() {
        // Check dependencies on app launch
        DependencyChecker.checkOnLaunch()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowToolbarStyle(.unified(showsTitle: false))
        .windowStyle(.hiddenTitleBar)
    }
}
