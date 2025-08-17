//
//  DevelopmentHelper.swift
//  TransCube
//
//  Created by Assistant on 2025-08-16.
//

import Foundation
import AppKit

enum DevelopmentHelper {
    
    // Check if running from Xcode
    static var isRunningFromXcode: Bool {
        // Check for Xcode environment variables
        ProcessInfo.processInfo.environment["__XCODE_BUILT_PRODUCTS_DIR_PATHS"] != nil ||
        ProcessInfo.processInfo.environment["XCODE_PRODUCT_BUILD_VERSION"] != nil
    }
    
    // Get the actual app path when running from Xcode
    static var developmentAppPath: String? {
        if isRunningFromXcode {
            // In Xcode, the app is in DerivedData
            return Bundle.main.bundlePath
        }
        return nil
    }
    
    // Show helpful message for developers
    static func showDevelopmentPermissionsInfo() {
        guard isRunningFromXcode else { return }
        
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "Development Mode - Full Disk Access Setup"
            alert.informativeText = """
            Running from Xcode (Development Mode)
            
            TransCube needs Full Disk Access to use homebrew tools.
            
            When you open System Settings, you might see:
            • "Terminal" - if running via xcodebuild
            • "Xcode" - if running from Xcode IDE
            • "TransCube" - if the app was previously installed
            
            Enable Full Disk Access for the appropriate app.
            
            App Location:
            \(developmentAppPath ?? "Unknown")
            
            After granting access, stop and re-run from Xcode.
            """
            alert.alertStyle = .informational
            alert.addButton(withTitle: "Open System Settings")
            alert.addButton(withTitle: "OK")
            
            let response = alert.runModal()
            if response == .alertFirstButtonReturn {
                FullDiskAccessHelper.openSystemSettings()
            }
        }
    }
}