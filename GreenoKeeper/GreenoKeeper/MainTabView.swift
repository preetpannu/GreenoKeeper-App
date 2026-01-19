//
//  MainTabView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 06/01/2026.
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        TabView {
            HomeView(isGuest: authVM.isGuest)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            NewsView()
                .tabItem {
                    Label("News", systemImage: "newspaper.fill")
                }

            if !authVM.isGuest {
                DonateView()
                    .tabItem {
                        Label("Schedule", systemImage: "leaf.fill")
                    }

                HistoryView()
                    .tabItem {
                        Label("History", systemImage: "clock.fill")
                    }

                AccountView()
                    .tabItem {
                        Label("Account", systemImage: "person.fill")
                    }
            } else {
                GuestAccountView()
                    .tabItem {
                        Label("Account", systemImage: "person.fill")
                    }
            }
        }
    }
}
