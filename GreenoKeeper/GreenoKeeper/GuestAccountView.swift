//
//  GuestAccountView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 09/01/2026.
//


import SwiftUI

struct GuestAccountView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 90))
                .foregroundColor(.green)

            Text("Guest Account")
                .font(.title2)
                .fontWeight(.bold)

            Text("You are currently using a guest account. To unlock all features, please create an account.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding()

            Button {
                authVM.signOut() // Takes back to SignUpView
            } label: {
                Text("Create an Account")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            Spacer()
        }
        .padding()
    }
}
