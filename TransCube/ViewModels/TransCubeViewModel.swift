//
//  TransCubeViewModel.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Combine
import Foundation
import SwiftUI

// MARK: - Current Video Being Added

struct CurrentVideoMetadata {
    var url: String = ""
    var title: String = ""
    var channel: String = ""
    var duration: String = ""
    var description: String = ""
    var isProcessing: Bool = false
    var showMetadata: Bool = false

    mutating func reset() {
        url = ""
        title = ""
        channel = ""
        duration = ""
        description = ""
        isProcessing = false
        showMetadata = false
    }
}

class TransCubeViewModel: ObservableObject {
    @Published var store: VideoStore
    @Published var selectedItem: NavigationItem?

    // Search state (unified for both sidebar and video list)
    @Published var searchText = ""

    // UI states
    @Published var isChannelsExpanded = true
    @Published var viewMode: ViewMode = .grid

    // Current video being added
    @Published var currentVideo = CurrentVideoMetadata()

    init() {
        store = VideoStore()
        loadMockData()
    }

    // MARK: - Computed Properties

    var allChannels: [String] {
        store.allChannels
    }

    var allVideosCount: Int {
        store.videos.count
    }

    func videosForChannel(_ channel: String) -> [Video] {
        store.videosForChannel(channel)
    }

    func videoCountForChannel(_ channel: String) -> Int {
        store.videosForChannel(channel).count
    }

    // MARK: - Video List Logic

    func filteredVideos(for channel: String?) -> [Video] {
        let channelVideos = channel == nil ? store.videos : store.videosForChannel(channel!)

        if searchText.isEmpty {
            return channelVideos
        }
        return channelVideos.filter { video in
            video.title.localizedCaseInsensitiveContains(searchText) ||
                video.channel.localizedCaseInsensitiveContains(searchText)
        }
    }

    // MARK: - Add Video Logic

    func fetchVideoMetadata() {
        currentVideo.isProcessing = true

        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self else { return }
            currentVideo.title = "Mock Video Title - \(currentVideo.url.suffix(10))"
            currentVideo.channel = "Sample Channel"
            currentVideo.duration = "15:42"
            currentVideo.description = "This is a mock description for the video. In a real implementation, this would contain the actual video description fetched from YouTube API."
            currentVideo.showMetadata = true
            currentVideo.isProcessing = false
        }
    }

    func downloadVideo() {
        store.addVideo(url: currentVideo.url)
        resetAddVideoForm()
    }

    func resetAddVideoForm() {
        currentVideo.reset()
    }

    private func loadMockData() {
        store.videos = [
            // Apple Developer Channel
            Video(
                title: "Introduction to SwiftUI",
                channel: "Apple Developer",
                duration: "45:32",
                thumbnailURL: "https://example.com/thumb1.jpg",
                videoURL: "https://youtube.com/watch?v=example1",
                addedDate: Date().addingTimeInterval(-86400),
                transcript: "Welcome to SwiftUI. Today we'll explore the fundamentals...",
                summary: "This video introduces SwiftUI, Apple's declarative UI framework.",
            ),
            Video(
                title: "iOS Development Best Practices",
                channel: "Apple Developer",
                duration: "52:18",
                thumbnailURL: "https://example.com/thumb11.jpg",
                videoURL: "https://youtube.com/watch?v=example11",
                addedDate: Date().addingTimeInterval(-950_400),
                transcript: "Building robust iOS applications requires following established best practices...",
                summary: "Comprehensive guide to iOS development best practices.",
            ),
            Video(
                title: "What's New in Xcode 16",
                channel: "Apple Developer",
                duration: "38:45",
                thumbnailURL: "https://example.com/thumb18.jpg",
                videoURL: "https://youtube.com/watch?v=example18",
                addedDate: Date().addingTimeInterval(-432_000),
                transcript: "Xcode 16 brings powerful new features for developers...",
                summary: "Overview of Xcode 16's new features and improvements.",
            ),
            Video(
                title: "Swift Concurrency Deep Dive",
                channel: "Apple Developer",
                duration: "67:20",
                thumbnailURL: "https://example.com/thumb19.jpg",
                videoURL: "https://youtube.com/watch?v=example19",
                addedDate: Date().addingTimeInterval(-604_800),
                transcript: "Understanding Swift's async/await and actor model...",
                summary: "Deep technical dive into Swift's concurrency features.",
            ),

            // Tech News Daily Channel
            Video(
                title: "Breaking News: Technology Advances",
                channel: "Tech News Daily",
                duration: "12:45",
                thumbnailURL: "https://example.com/thumb2.jpg",
                videoURL: "https://youtube.com/watch?v=example2",
                addedDate: Date().addingTimeInterval(-172_800),
                transcript: "Today's top technology news includes major breakthroughs...",
                summary: "Latest technology news covering AI breakthroughs.",
            ),
            Video(
                title: "Machine Learning Fundamentals",
                channel: "Tech News Daily",
                duration: "38:45",
                thumbnailURL: "https://example.com/thumb6.jpg",
                videoURL: "https://youtube.com/watch?v=example6",
                addedDate: Date().addingTimeInterval(-518_400),
                transcript: "Machine learning is transforming how we build software...",
                summary: "Complete introduction to machine learning concepts.",
            ),
            Video(
                title: "AI Revolution: GPT-5 Announced",
                channel: "Tech News Daily",
                duration: "15:30",
                thumbnailURL: "https://example.com/thumb20.jpg",
                videoURL: "https://youtube.com/watch?v=example20",
                addedDate: Date().addingTimeInterval(-259_200),
                transcript: "OpenAI announces GPT-5 with groundbreaking capabilities...",
                summary: "Coverage of GPT-5 announcement and its implications.",
            ),

            // Fireship Channel
            Video(
                title: "JavaScript in 100 Seconds",
                channel: "Fireship",
                duration: "2:18",
                thumbnailURL: "https://example.com/thumb21.jpg",
                videoURL: "https://youtube.com/watch?v=example21",
                addedDate: Date().addingTimeInterval(-345_600),
                transcript: "JavaScript is a high-level, interpreted programming language...",
                summary: "Ultra-fast introduction to JavaScript basics.",
            ),
            Video(
                title: "React in 100 Seconds",
                channel: "Fireship",
                duration: "2:06",
                thumbnailURL: "https://example.com/thumb22.jpg",
                videoURL: "https://youtube.com/watch?v=example22",
                addedDate: Date().addingTimeInterval(-432_000),
                transcript: "React is a JavaScript library for building user interfaces...",
                summary: "Quick overview of React framework essentials.",
            ),
            Video(
                title: "10 Programming Languages Explained",
                channel: "Fireship",
                duration: "11:17",
                thumbnailURL: "https://example.com/thumb23.jpg",
                videoURL: "https://youtube.com/watch?v=example23",
                addedDate: Date().addingTimeInterval(-518_400),
                transcript: "Let's explore 10 different programming languages and their use cases...",
                summary: "Comparison of popular programming languages.",
            ),

            // ThePrimeagen Channel
            Video(
                title: "Vim Motions for Beginners",
                channel: "ThePrimeagen",
                duration: "42:30",
                thumbnailURL: "https://example.com/thumb24.jpg",
                videoURL: "https://youtube.com/watch?v=example24",
                addedDate: Date().addingTimeInterval(-691_200),
                transcript: "Today we're going to learn about Vim motions and why they're amazing...",
                summary: "Introduction to Vim motions and efficient text editing.",
            ),
            Video(
                title: "Why I Use Neovim BTW",
                channel: "ThePrimeagen",
                duration: "28:45",
                thumbnailURL: "https://example.com/thumb25.jpg",
                videoURL: "https://youtube.com/watch?v=example25",
                addedDate: Date().addingTimeInterval(-777_600),
                transcript: "Let me tell you why Neovim is the greatest editor ever created...",
                summary: "Passionate explanation of Neovim's advantages.",
            ),
            Video(
                title: "Rust is the Future",
                channel: "ThePrimeagen",
                duration: "35:20",
                thumbnailURL: "https://example.com/thumb26.jpg",
                videoURL: "https://youtube.com/watch?v=example26",
                addedDate: Date().addingTimeInterval(-864_000),
                transcript: "Rust's memory safety and performance make it the future of systems programming...",
                summary: "Deep dive into Rust's benefits for systems programming.",
            ),

            // Web Dev Weekly Channel
            Video(
                title: "Web Development Trends 2025",
                channel: "Web Dev Weekly",
                duration: "34:50",
                thumbnailURL: "https://example.com/thumb17.jpg",
                videoURL: "https://youtube.com/watch?v=example17",
                addedDate: Date().addingTimeInterval(-1_468_800),
                transcript: "Web development continues to evolve rapidly...",
                summary: "Overview of current web development trends.",
            ),
            Video(
                title: "CSS Grid vs Flexbox",
                channel: "Web Dev Weekly",
                duration: "22:15",
                thumbnailURL: "https://example.com/thumb27.jpg",
                videoURL: "https://youtube.com/watch?v=example27",
                addedDate: Date().addingTimeInterval(-950_400),
                transcript: "Understanding when to use CSS Grid versus Flexbox...",
                summary: "Comprehensive comparison of CSS layout techniques.",
            ),
            Video(
                title: "Next.js 14 Full Tutorial",
                channel: "Web Dev Weekly",
                duration: "95:40",
                thumbnailURL: "https://example.com/thumb28.jpg",
                videoURL: "https://youtube.com/watch?v=example28",
                addedDate: Date().addingTimeInterval(-1_036_800),
                transcript: "Complete tutorial covering Next.js 14 from basics to advanced...",
                summary: "Full course on building applications with Next.js 14.",
            ),

            // Cultural Explorer Channel
            Video(
                title: "Understanding Japanese Culture",
                channel: "Cultural Explorer",
                duration: "28:15",
                thumbnailURL: "https://example.com/thumb3.jpg",
                videoURL: "https://youtube.com/watch?v=example3",
                addedDate: Date().addingTimeInterval(-259_200),
                transcript: "Japanese culture is a fascinating blend...",
                summary: "An exploration of Japanese culture.",
            ),
            Video(
                title: "Street Food in Thailand",
                channel: "Cultural Explorer",
                duration: "31:20",
                thumbnailURL: "https://example.com/thumb29.jpg",
                videoURL: "https://youtube.com/watch?v=example29",
                addedDate: Date().addingTimeInterval(-1_123_200),
                transcript: "Exploring the vibrant street food scene in Bangkok...",
                summary: "Tour of Thailand's amazing street food culture.",
            ),
            Video(
                title: "Traditional Music of India",
                channel: "Cultural Explorer",
                duration: "45:15",
                thumbnailURL: "https://example.com/thumb30.jpg",
                videoURL: "https://youtube.com/watch?v=example30",
                addedDate: Date().addingTimeInterval(-1_209_600),
                transcript: "The rich tradition of Indian classical music spans thousands of years...",
                summary: "Deep dive into Indian classical music traditions.",
            ),

            // Code with Chris Channel
            Video(
                title: "SwiftUI Tutorial for Beginners",
                channel: "Code with Chris",
                duration: "120:45",
                thumbnailURL: "https://example.com/thumb31.jpg",
                videoURL: "https://youtube.com/watch?v=example31",
                addedDate: Date().addingTimeInterval(-1_296_000),
                transcript: "Welcome to this complete SwiftUI tutorial for beginners...",
                summary: "Complete beginner's guide to SwiftUI development.",
            ),
            Video(
                title: "Build Your First iOS App",
                channel: "Code with Chris",
                duration: "85:30",
                thumbnailURL: "https://example.com/thumb32.jpg",
                videoURL: "https://youtube.com/watch?v=example32",
                addedDate: Date().addingTimeInterval(-1_382_400),
                transcript: "Let's build your very first iOS app from scratch...",
                summary: "Step-by-step guide to creating your first iOS application.",
            ),

            // Traversy Media Channel
            Video(
                title: "HTML & CSS Crash Course",
                channel: "Traversy Media",
                duration: "180:20",
                thumbnailURL: "https://example.com/thumb33.jpg",
                videoURL: "https://youtube.com/watch?v=example33",
                addedDate: Date().addingTimeInterval(-1_468_800),
                transcript: "In this crash course we'll cover HTML and CSS from the ground up...",
                summary: "Comprehensive crash course on HTML and CSS fundamentals.",
            ),
            Video(
                title: "Node.js Crash Course",
                channel: "Traversy Media",
                duration: "90:15",
                thumbnailURL: "https://example.com/thumb34.jpg",
                videoURL: "https://youtube.com/watch?v=example34",
                addedDate: Date().addingTimeInterval(-1_555_200),
                transcript: "Learn Node.js fundamentals including modules, NPM, and Express...",
                summary: "Fast-paced introduction to Node.js development.",
            ),
            Video(
                title: "Python Django Tutorial",
                channel: "Traversy Media",
                duration: "110:45",
                thumbnailURL: "https://example.com/thumb35.jpg",
                videoURL: "https://youtube.com/watch?v=example35",
                addedDate: Date().addingTimeInterval(-1_641_600),
                transcript: "Build a complete web application with Python and Django...",
                summary: "Full tutorial on building web apps with Django.",
            ),
        ]
    }
}
