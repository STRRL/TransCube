//
//  VideoTabsSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoTabsSection: View {
    let video: Video
    @Binding var selectedTab: DetailTab

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Picker("Detail Tab", selection: $selectedTab) {
                ForEach(DetailTab.allCases, id: \.self) { tab in
                    Label(tab.rawValue, systemImage: tab.icon)
                        .tag(tab)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .padding(.bottom)

            Group {
                switch selectedTab {
                case .transcript:
                    TranscriptView(transcript: video.transcript)
                case .summary:
                    SummaryView(summary: video.summary)
                case .notes:
                    NotesView()
                }
            }
            .padding()
            .background(Color(NSColor.controlBackgroundColor))
            .cornerRadius(8)
            .padding(.horizontal)
            .padding(.bottom)
        }
    }
}
