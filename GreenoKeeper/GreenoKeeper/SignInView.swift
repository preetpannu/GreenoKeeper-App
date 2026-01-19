//
//  SignInView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 05/01/2026.
//

import SwiftUI

struct SignInView: View {
    @EnvironmentObject var authVM: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isSigningIn = false

    var body: some View {
        NavigationStack {
            ZStack {

                LinearGradient(
                    colors: [Color.green.opacity(0.4), .white],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 16) {

                    Image("greeno_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)

                    Text("GreenoKeeper")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("Sign in to continue your sustainability journey 🌱")
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)

                    TextField("Email", text: $email)
                        .textInputAutocapitalization(.never)
                        .textFieldStyle(.roundedBorder)

                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }

                    // Sign In Button
                    Button {
                        isSigningIn = true
                        authVM.signIn(email: email, password: password) { success, error in
                            isSigningIn = false
                            errorMessage = error ?? ""
                        }
                    } label: {
                        if isSigningIn {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Sign In")
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    }
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .disabled(isSigningIn)

                    // Navigation to SignUp
                    NavigationLink("Don't have an account? Sign up",
                                   destination: SignUpView())
                        .foregroundColor(.green)

                    // Continue as Guest
                    Button("Continue as Guest") {
                        authVM.continueAsGuest()
                    }
                    .foregroundColor(.green)
                    .padding(.top, 4)
                }
                .padding()
                .frame(maxWidth: 340)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 10)
            }
        }
    }
}
