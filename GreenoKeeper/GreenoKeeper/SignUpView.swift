//
//  SignUpView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 05/01/2026.
//

import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var authVM: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var phone = ""
    @State private var errorMessage = ""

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

                    Text("Join the sustainability initiative 🌱 and make every action count")
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)

                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)

                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)

                    TextField("Phone Number", text: $phone)
                        .textFieldStyle(.roundedBorder)

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }

                    Button {
                        authVM.signUp(email: email, password: password, phone: phone) { _, error in
                            errorMessage = error ?? ""
                        }
                    } label: {
                        Text("Sign Up")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }

                    NavigationLink("Already have an account? Sign in",
                                   destination: SignInView())
                        .foregroundColor(.green)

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
