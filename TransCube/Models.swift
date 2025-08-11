//
//  Models.swift
//  TransCube
//
//  Created by Assistant on 2025-08-11.
//

import Combine
import Foundation
import SwiftUI

enum VideoCategory: String, CaseIterable, Identifiable {
    case all = "All Videos"
    case tech = "Technology"
    case news = "News"
    case culture = "Culture"
    case geography = "Geography"
    case science = "Science"
    case education = "Education"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .all: "square.grid.2x2"
        case .tech: "cpu"
        case .news: "newspaper"
        case .culture: "theatermasks"
        case .geography: "globe"
        case .science: "flask"
        case .education: "graduationcap"
        }
    }
}

struct Video: Identifiable {
    let id = UUID()
    let title: String
    let channel: String
    let duration: String
    let thumbnailURL: String
    let videoURL: String
    let category: VideoCategory
    let addedDate: Date
    let transcript: String
    let summary: String

    static let mockVideos: [Video] = [
        Video(
            title: "Introduction to SwiftUI",
            channel: "Apple Developer",
            duration: "45:32",
            thumbnailURL: "https://example.com/thumb1.jpg",
            videoURL: "https://youtube.com/watch?v=example1",
            category: .tech,
            addedDate: Date().addingTimeInterval(-86400),
            transcript: "Welcome to SwiftUI. Today we'll explore the fundamentals of building beautiful user interfaces...\n\nFirst, let's understand what SwiftUI is. SwiftUI is Apple's modern declarative framework for building user interfaces across all Apple platforms...\n\nThe key concepts include: Views, Modifiers, State Management, and Data Flow...",
            summary: "This video introduces SwiftUI, Apple's declarative UI framework. It covers fundamental concepts including views, modifiers, and state management, providing practical examples for building modern iOS applications.",
        ),
        Video(
            title: "Breaking News: Technology Advances",
            channel: "Tech News Daily",
            duration: "12:45",
            thumbnailURL: "https://example.com/thumb2.jpg",
            videoURL: "https://youtube.com/watch?v=example2",
            category: .news,
            addedDate: Date().addingTimeInterval(-172_800),
            transcript: "Today's top technology news includes major breakthroughs in AI research...\n\nResearchers at leading universities have announced new findings that could revolutionize how we interact with computers...",
            summary: "Latest technology news covering AI breakthroughs, quantum computing advances, and major tech company announcements.",
        ),
        Video(
            title: "Understanding Japanese Culture",
            channel: "Cultural Explorer",
            duration: "28:15",
            thumbnailURL: "https://example.com/thumb3.jpg",
            videoURL: "https://youtube.com/watch?v=example3",
            category: .culture,
            addedDate: Date().addingTimeInterval(-259_200),
            transcript: "Japanese culture is a fascinating blend of ancient traditions and modern innovations...\n\nFrom tea ceremonies to bullet trains, Japan offers unique insights into how tradition and modernity can coexist...",
            summary: "An exploration of Japanese culture, examining traditional practices, modern society, and the unique blend of old and new that defines contemporary Japan.",
        ),
        Video(
            title: "Geography of the Amazon Rainforest",
            channel: "Geography Now",
            duration: "35:20",
            thumbnailURL: "https://example.com/thumb4.jpg",
            videoURL: "https://youtube.com/watch?v=example4",
            category: .geography,
            addedDate: Date().addingTimeInterval(-345_600),
            transcript: "The Amazon Rainforest spans across nine countries in South America...\n\nCovering approximately 5.5 million square kilometers, it's the world's largest tropical rainforest...",
            summary: "Comprehensive overview of the Amazon Rainforest's geography, including its biodiversity, climate systems, and ecological importance.",
        ),
        Video(
            title: "Quantum Physics Explained",
            channel: "Science Simplified",
            duration: "22:10",
            thumbnailURL: "https://example.com/thumb5.jpg",
            videoURL: "https://youtube.com/watch?v=example5",
            category: .science,
            addedDate: Date().addingTimeInterval(-432_000),
            transcript: "Quantum physics might seem complicated, but let's break it down into understandable concepts...\n\nAt the quantum level, particles behave in ways that seem to defy our everyday understanding of physics...",
            summary: "A simplified explanation of quantum physics principles, including wave-particle duality, superposition, and quantum entanglement.",
        ),
        Video(
            title: "Machine Learning Fundamentals",
            channel: "AI Academy",
            duration: "38:45",
            thumbnailURL: "https://example.com/thumb6.jpg",
            videoURL: "https://youtube.com/watch?v=example6",
            category: .tech,
            addedDate: Date().addingTimeInterval(-518_400),
            transcript: "Machine learning is transforming how we build software...\n\nIn this comprehensive introduction, we'll cover supervised learning, unsupervised learning, and neural networks...",
            summary: "Complete introduction to machine learning concepts, algorithms, and practical applications in modern software development.",
        ),
        Video(
            title: "Climate Change: Latest Reports",
            channel: "Environmental News Network",
            duration: "15:30",
            thumbnailURL: "https://example.com/thumb7.jpg",
            videoURL: "https://youtube.com/watch?v=example7",
            category: .news,
            addedDate: Date().addingTimeInterval(-604_800),
            transcript: "The latest IPCC report reveals concerning trends in global climate patterns...\n\nScientists warn that immediate action is needed to prevent catastrophic consequences...",
            summary: "Analysis of recent climate change reports, discussing global temperature trends, environmental impacts, and proposed solutions.",
        ),
        Video(
            title: "The Renaissance Art Movement",
            channel: "Art History Channel",
            duration: "42:15",
            thumbnailURL: "https://example.com/thumb8.jpg",
            videoURL: "https://youtube.com/watch?v=example8",
            category: .culture,
            addedDate: Date().addingTimeInterval(-691_200),
            transcript: "The Renaissance marked a pivotal moment in human history...\n\nFrom Leonardo da Vinci to Michelangelo, this period produced some of the world's most celebrated artworks...",
            summary: "Exploring the Renaissance period's artistic achievements, key figures, and lasting impact on Western culture.",
        ),
        Video(
            title: "Exploring the Sahara Desert",
            channel: "Desert Documentaries",
            duration: "31:20",
            thumbnailURL: "https://example.com/thumb9.jpg",
            videoURL: "https://youtube.com/watch?v=example9",
            category: .geography,
            addedDate: Date().addingTimeInterval(-777_600),
            transcript: "The Sahara Desert is the world's largest hot desert...\n\nSpanning across North Africa, it covers an area of over 9 million square kilometers...",
            summary: "Journey through the Sahara Desert, examining its formation, unique ecosystems, and the communities that call it home.",
        ),
        Video(
            title: "DNA and Genetic Engineering",
            channel: "Biology Basics",
            duration: "26:40",
            thumbnailURL: "https://example.com/thumb10.jpg",
            videoURL: "https://youtube.com/watch?v=example10",
            category: .science,
            addedDate: Date().addingTimeInterval(-864_000),
            transcript: "DNA is the blueprint of life...\n\nModern genetic engineering techniques like CRISPR are revolutionizing medicine and agriculture...",
            summary: "Understanding DNA structure, function, and the revolutionary potential of genetic engineering technologies.",
        ),
        Video(
            title: "iOS Development Best Practices",
            channel: "Swift Developers",
            duration: "52:18",
            thumbnailURL: "https://example.com/thumb11.jpg",
            videoURL: "https://youtube.com/watch?v=example11",
            category: .tech,
            addedDate: Date().addingTimeInterval(-950_400),
            transcript: "Building robust iOS applications requires following established best practices...\n\nFrom architecture patterns to testing strategies, we'll cover everything you need to know...",
            summary: "Comprehensive guide to iOS development best practices, covering architecture, testing, performance optimization, and code organization.",
        ),
        Video(
            title: "Mathematics in Daily Life",
            channel: "Math Made Easy",
            duration: "19:55",
            thumbnailURL: "https://example.com/thumb12.jpg",
            videoURL: "https://youtube.com/watch?v=example12",
            category: .education,
            addedDate: Date().addingTimeInterval(-1_036_800),
            transcript: "Mathematics is everywhere in our daily lives...\n\nFrom calculating tips to understanding compound interest, math skills are essential...",
            summary: "Practical applications of mathematics in everyday situations, making math relevant and accessible to everyone.",
        ),
        Video(
            title: "Stock Market Analysis Today",
            channel: "Financial Times",
            duration: "8:30",
            thumbnailURL: "https://example.com/thumb13.jpg",
            videoURL: "https://youtube.com/watch?v=example13",
            category: .news,
            addedDate: Date().addingTimeInterval(-1_123_200),
            transcript: "Today's market saw significant movements in tech stocks...\n\nAnalysts attribute the changes to recent Federal Reserve announcements...",
            summary: "Daily stock market analysis covering major indices, sector performance, and expert predictions for market trends.",
        ),
        Video(
            title: "Ancient Egyptian Civilization",
            channel: "History Uncovered",
            duration: "48:22",
            thumbnailURL: "https://example.com/thumb14.jpg",
            videoURL: "https://youtube.com/watch?v=example14",
            category: .culture,
            addedDate: Date().addingTimeInterval(-1_209_600),
            transcript: "Ancient Egypt remains one of history's most fascinating civilizations...\n\nFrom the pyramids to hieroglyphics, their achievements continue to amaze us...",
            summary: "Deep dive into ancient Egyptian civilization, exploring their architectural marvels, religious beliefs, and cultural practices.",
        ),
        Video(
            title: "The Arctic Circle Ecosystem",
            channel: "Polar Expeditions",
            duration: "37:45",
            thumbnailURL: "https://example.com/thumb15.jpg",
            videoURL: "https://youtube.com/watch?v=example15",
            category: .geography,
            addedDate: Date().addingTimeInterval(-1_296_000),
            transcript: "The Arctic Circle is home to unique ecosystems adapted to extreme conditions...\n\nPolar bears, arctic foxes, and countless other species thrive in this frozen landscape...",
            summary: "Exploring the Arctic Circle's unique geography, wildlife adaptations, and the impacts of climate change on polar regions.",
        ),
        Video(
            title: "Space Exploration: Mars Mission",
            channel: "Space & Beyond",
            duration: "29:18",
            thumbnailURL: "https://example.com/thumb16.jpg",
            videoURL: "https://youtube.com/watch?v=example16",
            category: .science,
            addedDate: Date().addingTimeInterval(-1_382_400),
            transcript: "The latest Mars rover mission has made groundbreaking discoveries...\n\nEvidence of ancient water systems and potential signs of past microbial life...",
            summary: "Latest updates from Mars exploration missions, discussing discoveries, technological challenges, and future colonization plans.",
        ),
        Video(
            title: "Web Development Trends 2025",
            channel: "Web Dev Weekly",
            duration: "34:50",
            thumbnailURL: "https://example.com/thumb17.jpg",
            videoURL: "https://youtube.com/watch?v=example17",
            category: .tech,
            addedDate: Date().addingTimeInterval(-1_468_800),
            transcript: "Web development continues to evolve rapidly...\n\nNew frameworks, WebAssembly advances, and AI integration are reshaping how we build for the web...",
            summary: "Overview of current web development trends, emerging technologies, and predictions for the future of web applications.",
        ),
        Video(
            title: "Learning Languages Efficiently",
            channel: "Polyglot Academy",
            duration: "25:35",
            thumbnailURL: "https://example.com/thumb18.jpg",
            videoURL: "https://youtube.com/watch?v=example18",
            category: .education,
            addedDate: Date().addingTimeInterval(-1_555_200),
            transcript: "Mastering a new language doesn't have to take years...\n\nWith the right techniques and consistent practice, fluency is achievable in months...",
            summary: "Evidence-based strategies for rapid language acquisition, including immersion techniques and memory optimization methods.",
        ),
        Video(
            title: "Cryptocurrency Market Update",
            channel: "Crypto Daily",
            duration: "11:20",
            thumbnailURL: "https://example.com/thumb19.jpg",
            videoURL: "https://youtube.com/watch?v=example19",
            category: .news,
            addedDate: Date().addingTimeInterval(-1_641_600),
            transcript: "Bitcoin and Ethereum show significant price movements...\n\nRegulatory developments in major markets are influencing cryptocurrency adoption...",
            summary: "Daily cryptocurrency market analysis, covering price movements, regulatory news, and emerging blockchain technologies.",
        ),
        Video(
            title: "Philosophy: Ethics in AI",
            channel: "Modern Philosophy",
            duration: "41:15",
            thumbnailURL: "https://example.com/thumb20.jpg",
            videoURL: "https://youtube.com/watch?v=example20",
            category: .education,
            addedDate: Date().addingTimeInterval(-1_728_000),
            transcript: "As AI becomes more sophisticated, ethical questions become more pressing...\n\nHow do we ensure AI systems align with human values and prevent unintended consequences?...",
            summary: "Philosophical examination of artificial intelligence ethics, exploring moral implications and frameworks for responsible AI development.",
        ),
    ]
}

class VideoStore: ObservableObject {
    @Published var videos: [Video] = Video.mockVideos
    @Published var selectedCategory: VideoCategory = .all
    @Published var selectedVideo: Video?

    var filteredVideos: [Video] {
        if selectedCategory == .all {
            return videos
        }
        return videos.filter { $0.category == selectedCategory }
    }

    func addVideo(url: String) {
        let newVideo = Video(
            title: "New Video from \(url)",
            channel: "Sample Channel",
            duration: "10:30",
            thumbnailURL: "https://example.com/new-thumb.jpg",
            videoURL: url,
            category: .tech,
            addedDate: Date(),
            transcript: "This is a mock transcript for the new video...",
            summary: "Mock summary for the newly added video.",
        )
        videos.append(newVideo)
    }
}
