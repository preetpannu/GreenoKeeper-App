//
//  RootView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 09/01/2026.
//


import SwiftUI

struct RootView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        Group {
            if authVM.user != nil || authVM.isGuest {
                MainTabView() // User logged in or guest → go to main tabs
            } else {
                SignUpView() // First screen for new users
            }
        }
        .animation(.easeInOut, value: authVM.user)
        .animation(.easeInOut, value: authVM.isGuest)
    }
}
