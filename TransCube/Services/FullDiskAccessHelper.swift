//
//  FullDiskAccessHelper.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Foundation
import AppKit

enum FullDiskAccessHelper {
    
    // Check if we have Full Disk Access by trying to access a protected file
    // This will automatically add the app to the Full Disk Access list (unchecked) on macOS 10.15+
    static func hasFullDiskAccess() -> Bool {
        // First, try to read a system file that requires FDA
        // This attempt will add our app to the FDA list if it's not already there
        let testPath = "/Library/Application Support/com.apple.TCC/TCC.db"
        
        // Try to read the file - this will fail without FDA but adds us to the list
        _ = try? Data(contentsOf: URL(fileURLWithPath: testPath))
        
        // Now check if we can actually access homebrew
        let homebrewPath = "/opt/homebrew/bin/yt-dlp"
        if FileManager.default.isReadableFile(atPath: homebrewPath) {
            return true
        }
        
        // Also check Intel location
        let intelPath = "/usr/local/bin/yt-dlp"
        if FileManager.default.isReadableFile(atPath: intelPath) {
            return true
        }
        
        // Try alternative check with Time Machine preferences
        let tmPath = "/Library/Preferences/com.apple.TimeMachine.plist"
        return FileManager.default.isReadableFile(atPath: tmPath)
    }
    
    // Force the app to appear in Full Disk Access list
    static func requestFullDiskAccessListing() {
        // Attempting to read these files will add the app to FDA list
        let protectedPaths = [
            "/Library/Application Support/com.apple.TCC/TCC.db",
            "/Library/Preferences/com.apple.TimeMachine.plist",
            "~/Library/Safari/Bookmarks.plist"
        ]
        
        for path in protectedPaths {
            let expandedPath = NSString(string: path).expandingTildeInPath
            _ = try? Data(contentsOf: URL(fileURLWithPath: expandedPath))
        }
    }
    
    // Show alert and guide user to System Preferences
    static func promptForFullDiskAccess() {
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "Full Disk Access Required"
            alert.informativeText = """
            TransCube needs Full Disk Access permission to execute homebrew tools (yt-dlp, ffmpeg, yap).
            
            Please follow these steps:
            1. Click "Open System Settings" below
            2. Look for TransCube in the list (it should appear now)
            3. Enable the toggle next to TransCube
            4. Quit and restart TransCube
            
            Note for Development: The app may show as "Terminal" or "Xcode" if running from Xcode.
            Location: /opt/homebrew/bin/ requires Full Disk Access
            """
            alert.alertStyle = .warning
            alert.addButton(withTitle: "Open System Settings")
            alert.addButton(withTitle: "Later")
            
            let response = alert.runModal()
            if response == .alertFirstButtonReturn {
                openSystemSettings()
            }
        }
    }
    
    // Open System Settings to Full Disk Access page
    static func openSystemSettings() {
        // This URL scheme opens directly to Full Disk Access in Privacy & Security
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
            NSWorkspace.shared.open(url)
        }
    }
    
    // Check on app launch and prompt if needed
    static func checkAndPromptIfNeeded() {
        // First, ensure we're in the Full Disk Access list
        requestFullDiskAccessListing()
        
        // Now check if we have access
        if !hasFullDiskAccess() {
            // Check if homebrew tools exist but we can't access them
            let fileManager = FileManager.default
            
            // Try a different approach - check parent directory
            if fileManager.fileExists(atPath: "/opt/homebrew") || fileManager.fileExists(atPath: "/usr/local/Homebrew") {
                // Homebrew exists but we don't have permission
                // Give a small delay to ensure the app appears in the list
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    promptForFullDiskAccess()
                }
            } else {
                // Homebrew might not be installed at all
                print("Homebrew tools may not be installed")
            }
        } else {
            print("Full Disk Access granted - can access homebrew tools")
        }
    }
}