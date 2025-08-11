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
        VStack(alignment: .leading, spacing: 16) {
            // Native macOS segmented control style - full width
            Picker("", selection: $selectedTab) {
                ForEach(DetailTab.allCases, id: \.self) { tab in
                    Text(tab.rawValue)
                        .tag(tab)
                }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.top, 16)

            // Tab content with GroupBox styling
            GroupBox {
                Group {
                    switch selectedTab {
                    case .about:
                        AboutView(video: video)
                    case .transcript:
                        TranscriptView(transcript: video.transcript)
                    case .summary:
                        SummaryView(summary: video.summary)
                    case .chats:
                        ChatsView(video: video)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }
}
