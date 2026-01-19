//
//  HomeView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 02/01/2026.
//

import SwiftUI

struct HomeView: View {
    var isGuest: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    
                    if isGuest {
                        Text("⚠️ You are in Guest mode. To unlock donation scheduling and track your contributions, please create an account.")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.red)
                            .padding()
                    }
                    
                    Image("greeno_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120)

                    Text("GreenoKeeper")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("""
GreenoKeeper is a sustainability initiative designed to streamline recycling donations and track environmental impact.

Founded by Preet Pannu from Abu Dhabi, and inspired by the works of the Emirates Environmental Group (EEG) as well as Preet's experience with recycling initiatives over the past few years, this app was created to streamline and collectivize the recycling process.

Together, we empower communities to reduce waste and protect the environment 🌱
""")
                        .multilineTextAlignment(.center)
                        .font(.subheadline)
                        .padding(.horizontal)

                    

                    Spacer()
                }
                .padding()
            }
            .background(
                LinearGradient(
                    colors: [Color.green.opacity(0.6), .black],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            )
        }
    }
}
