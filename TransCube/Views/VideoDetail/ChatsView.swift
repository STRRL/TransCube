//
//  ChatsView.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import SwiftUI

struct ChatsView: View {
    let video: Video
    @State private var messages: [ChatMessage] = []
    @State private var newMessage: String = ""
    @FocusState private var isInputFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Chat messages area
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        if messages.isEmpty {
                            EmptyChatView()
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 40)
                        } else {
                            ForEach(messages) { message in
                                ChatBubble(message: message)
                            }
                        }
                    }
                    .padding()
                    .id("messagesBottom")
                }
                .background(Color(NSColor.textBackgroundColor))
                .cornerRadius(8)
                .onChange(of: messages.count) { _ in
                    withAnimation {
                        proxy.scrollTo("messagesBottom", anchor: .bottom)
                    }
                }
            }

            // Input area
            HStack(spacing: 12) {
                TextField("Type a message or question about this video...", text: $newMessage)
                    .textFieldStyle(.plain)
                    .padding(8)
                    .background(Color(NSColor.controlBackgroundColor))
                    .cornerRadius(6)
                    .focused($isInputFocused)
                    .onSubmit {
                        sendMessage()
                    }

                Button(action: sendMessage) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(newMessage.isEmpty ? .secondary : .accentColor)
                }
                .buttonStyle(.plain)
                .disabled(newMessage.isEmpty)
            }
            .padding(.top, 12)
        }
    }

    private func sendMessage() {
        guard !newMessage.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }

        let userMessage = ChatMessage(
            id: UUID(),
            text: newMessage,
            isUser: true,
            timestamp: Date(),
        )

        messages.append(userMessage)

        // Simulate AI response (in real app, this would call an API)
        let responseText = generateMockResponse(for: newMessage)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let aiMessage = ChatMessage(
                id: UUID(),
                text: responseText,
                isUser: false,
                timestamp: Date(),
            )
            messages.append(aiMessage)
        }

        newMessage = ""
    }

    private func generateMockResponse(for message: String) -> String {
        // Mock responses based on keywords
        if message.lowercased().contains("summary") {
            "This video discusses \(video.title). The main topics covered include the key concepts and practical applications discussed by \(video.channel)."
        } else if message.lowercased().contains("time") || message.lowercased().contains("duration") {
            "This video is \(video.duration) long. It was added to your library on \(formatDate(video.addedDate))."
        } else if message.lowercased().contains("channel") {
            "This video is from the \(video.channel) channel, which focuses on high-quality educational content."
        } else {
            "That's an interesting question about the video. Based on the content, I can help you understand the key concepts better. What specific aspect would you like to explore?"
        }
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

struct ChatMessage: Identifiable {
    let id: UUID
    let text: String
    let isUser: Bool
    let timestamp: Date
}

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isUser {
                Spacer(minLength: 60)
            }

            VStack(alignment: message.isUser ? .trailing : .leading, spacing: 4) {
                Text(message.text)
                    .font(.system(size: 14))
                    .foregroundColor(message.isUser ? .white : .primary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(message.isUser ? Color.accentColor : Color(NSColor.controlBackgroundColor)),
                    )

                Text(formatTime(message.timestamp))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            if !message.isUser {
                Spacer(minLength: 60)
            }
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct EmptyChatView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "bubble.left.and.bubble.right")
                .font(.system(size: 48))
                .foregroundColor(.secondary.opacity(0.5))

            Text("No messages yet")
                .font(.headline)
                .foregroundColor(.secondary)

            Text("Ask questions or discuss this video")
                .font(.subheadline)
                .foregroundColor(.secondary.opacity(0.8))
        }
    }
}

#Preview {
    ChatsView(video: Video(
        title: "Sample Video",
        channel: "Sample Channel",
        duration: "10:00",
        thumbnailURL: "",
        videoURL: "",
        addedDate: Date(),
        transcript: "Sample transcript",
        summary: "Sample summary",
    ))
    .frame(width: 600, height: 500)
    .padding()
}
