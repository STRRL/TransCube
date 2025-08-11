//
//  ViewMode.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum ViewMode: String, CaseIterable {
    case grid = "Grid"
    case list = "List"

    var icon: String {
        switch self {
        case .grid: "square.grid.2x2"
        case .list: "list.bullet"
        }
    }
}
