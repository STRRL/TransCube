//
//  VideoPlayerSection.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct VideoPlayerSection: View {
    @Binding var isPlaying: Bool
    @Binding var currentTime: Double
    let totalTime: Double

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient(
                    colors: [Color.black, Color.black.opacity(0.8)],
                    startPoint: .top,
                    endPoint: .bottom,
                ))
                .aspectRatio(16 / 9, contentMode: .fit)
                .overlay(
                    VStack(spacing: 20) {
                        Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.white.opacity(0.9))
                            .onTapGesture {
                                withAnimation {
                                    isPlaying.toggle()
                                }
                            }

                        VStack(spacing: 8) {
                            Slider(value: $currentTime, in: 0 ... totalTime)
                                .tint(.white)

                            HStack {
                                Text(formatTime(currentTime))
                                    .font(.caption)
                                    .monospacedDigit()
                                    .foregroundColor(.white)

                                Spacer()

                                Text(formatTime(totalTime))
                                    .font(.caption)
                                    .monospacedDigit()
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 40)
                    },
                )
                .shadow(radius: 10)
        }
        .padding()
    }

    private func formatTime(_ seconds: Double) -> String {
        let minutes = Int(seconds) / 60
        let seconds = Int(seconds) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
