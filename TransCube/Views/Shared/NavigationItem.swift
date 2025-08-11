//
//  NavigationItem.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum NavigationItem: Hashable {
    case addNew
    case category(VideoCategory)
    case video(Video)

    static func == (lhs: NavigationItem, rhs: NavigationItem) -> Bool {
        switch (lhs, rhs) {
        case (.addNew, .addNew):
            true
        case let (.category(lCat), .category(rCat)):
            lCat.id == rCat.id
        case let (.video(lVideo), .video(rVideo)):
            lVideo.id == rVideo.id
        default:
            false
        }
    }

    func hash(into hasher: inout Hasher) {
        switch self {
        case .addNew:
            hasher.combine("addNew")
        case let .category(cat):
            hasher.combine("category")
            hasher.combine(cat.id)
        case let .video(video):
            hasher.combine("video")
            hasher.combine(video.id)
        }
    }
}
