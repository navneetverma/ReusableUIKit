//
//  ReusableUIDemoApp.swift
//  ReusableUIDemo
//
//  Created by Navneet Verma on 12/6/26.
//

import ReusableUI
import SwiftUI

@main
struct ReusableUIDemoApp: App {

    init() {
        registerReusableUIFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                // Apply the theme accent to system controls too (navigation, toggles, pickers).
                .tint(Color.SS.accent)
        }
    }
}
