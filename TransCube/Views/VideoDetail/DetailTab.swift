//
//  DetailTab.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum DetailTab: String, CaseIterable {
    case about = "About"
    case transcript = "Transcript"
    case summary = "Summary"
    case chats = "Chats"

    var icon: String {
        switch self {
        case .about: "info.circle"
        case .transcript: "text.alignleft"
        case .summary: "doc.text"
        case .chats: "bubble.left.and.bubble.right"
        }
    }
}
