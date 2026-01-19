//
//  GreenoKeeperApp.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 02/01/2026.
//

import SwiftUI
import FirebaseCore

@main
struct GreenoKeeperApp: App {

    @StateObject private var authVM = AuthViewModel()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
        }
    }
}
