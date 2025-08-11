//
//  NavigationItem.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum NavigationItem: Hashable {
    case addNew
    case allVideos
    case channel(String)
    case video(Video)

    static func == (lhs: NavigationItem, rhs: NavigationItem) -> Bool {
        switch (lhs, rhs) {
        case (.addNew, .addNew):
            true
        case (.allVideos, .allVideos):
            true
        case let (.channel(lChannel), .channel(rChannel)):
            lChannel == rChannel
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
        case .allVideos:
            hasher.combine("allVideos")
        case let .channel(name):
            hasher.combine("channel")
            hasher.combine(name)
        case let .video(video):
            hasher.combine("video")
            hasher.combine(video.id)
        }
    }
}
