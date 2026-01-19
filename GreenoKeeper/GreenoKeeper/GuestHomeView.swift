//
//  GuestHomeView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 08/01/2026.
//


import SwiftUI

struct GuestHomeView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Image("greeno_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120)

                Text("🌱 GreenoKeeper")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("""
You are currently in Guest mode. To unlock donation scheduling and track your contributions, please create an account.
""")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.red)
                    .padding()

                NavigationLink("View News") {
                    NewsView()
                }
                .buttonStyle(.bordered)

                Button("Sign In") {
                    authVM.signOut() // Go back to SignUpView to allow sign in
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)

                Button("Create Account") {
                    authVM.signOut() // Go back to SignUpView to allow account creation
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)

                Spacer()
            }
            .padding()
        }
    }
}
