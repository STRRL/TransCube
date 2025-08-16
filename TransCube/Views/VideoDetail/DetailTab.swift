//
//  DetailTab.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum DetailTab: String, CaseIterable {
    case about = "About"
    case summary = "Summary"
    case transcript = "Transcript"

    var icon: String {
        switch self {
        case .about: "info.circle"
        case .summary: "doc.text"
        case .transcript: "text.alignleft"
        }
    }
}
