//
//  RejinoteApp.swift
//  Rejinote
//
//  Created by Pramath S on 06/11/25.
//

import SwiftUI

@main
struct RejinoteApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(\.font,CustomFont.body)
        }
    }
}
