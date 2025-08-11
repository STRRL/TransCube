//
//  TransCubeApp.swift
//  TransCube
//
//  Created by Zhiqiang ZHOU on 2025-08-10.
//

import SwiftUI

@main
struct TransCubeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowToolbarStyle(.unified(showsTitle: false))
        .windowStyle(.hiddenTitleBar)
    }
}
