//
//  DetailTab.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Foundation

enum DetailTab: String, CaseIterable {
    case transcript = "Transcript"
    case summary = "Summary"
    case notes = "Notes"

    var icon: String {
        switch self {
        case .transcript: "text.alignleft"
        case .summary: "doc.text"
        case .notes: "note.text"
        }
    }
}
