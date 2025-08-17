//
//  PopularVideosSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import SwiftUI

struct PopularVideosSection: View {
    @EnvironmentObject var viewModel: TransCubeViewModel
    
    struct PopularVideo {
        let title: String
        let channel: String
        let url: String
        let duration: String
        let icon: String
    }
    
    let popularVideos = [
        PopularVideo(
            title: "Never Gonna Give You Up",
            channel: "Rick Astley",
            url: "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
            duration: "3:33",
            icon: "music.note"
        ),
        PopularVideo(
            title: "Joe Rogan Experience #2281",
            channel: "Elon Musk",
            url: "https://www.youtube.com/watch?v=sSOxPJDuPJk",
            duration: "3:16:31",
            icon: "mic"
        ),
        PopularVideo(
            title: "Focus, Stress, Relationships",
            channel: "Andrew Huberman | Lex Fridman #277",
            url: "https://www.youtube.com/watch?v=lvh3g7eszVQ",
            duration: "4:25:59",
            icon: "brain"
        )
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section header
            HStack {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                Text("Popular Videos")
                    .font(.headline)
            }
            .padding(.horizontal)
            
            // Video cards
            VStack(spacing: 12) {
                ForEach(popularVideos, id: \.url) { video in
                    PopularVideoCard(video: video) {
                        // Set the URL and fetch metadata
                        viewModel.currentVideo.url = video.url
                        viewModel.fetchVideoMetadata()
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(12)
    }
}

struct PopularVideoCard: View {
    let video: PopularVideosSection.PopularVideo
    let onSelect: () -> Void
    @State private var isHovered = false
    
    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 16) {
                // Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.accentColor.opacity(0.1))
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: video.icon)
                        .font(.system(size: 20))
                        .foregroundColor(.accentColor)
                }
                
                // Video info
                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    HStack(spacing: 8) {
                        Text(video.channel)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                        
                        Text("•")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Label(video.duration, systemImage: "clock")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                // Arrow icon
                Image(systemName: "arrow.right.circle.fill")
                    .foregroundColor(.accentColor)
                    .opacity(isHovered ? 1 : 0.5)
                    .scaleEffect(isHovered ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: isHovered)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(NSColor.controlColor))
                    .shadow(color: .black.opacity(isHovered ? 0.15 : 0.05), radius: isHovered ? 8 : 4)
            )
            .scaleEffect(isHovered ? 1.02 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: isHovered)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            isHovered = hovering
        }
        .help("Click to use this video URL")
    }
}

#Preview {
    PopularVideosSection()
        .environmentObject(TransCubeViewModel())
        .frame(width: 600)
        .padding()
}