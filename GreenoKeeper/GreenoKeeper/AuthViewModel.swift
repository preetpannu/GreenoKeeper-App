//
//  AuthViewModel.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 06/01/2026.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine


@MainActor
class AuthViewModel: ObservableObject {

    // MARK: - Published Properties
    @Published var user: User?
    @Published var isGuest: Bool = false
    @Published var errorMessage: String = ""
    @Published var isLoading: Bool = false

    private var authHandle: AuthStateDidChangeListenerHandle?

    // MARK: - Init
    init() {
        user = Auth.auth().currentUser

        authHandle = Auth.auth().addStateDidChangeListener { _, user in
            Task { @MainActor in
                self.user = user
                self.isGuest = (user == nil)
            }
        }
    }

    deinit {
        if let handle = authHandle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }

    // MARK: - Continue as Guest
    func continueAsGuest() {
        isGuest = true
        user = nil
    }

    // MARK: - Sign Up
    func signUp(
        email: String,
        password: String,
        phone: String,
        completion: @escaping (Bool, String?) -> Void
    ) {
        errorMessage = ""

        guard !email.isEmpty, password.count >= 6, !phone.isEmpty else {
            let error = "Please enter a valid email, password, and phone number."
            errorMessage = error
            completion(false, error)
            return
        }

        isLoading = true

        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            Task { @MainActor in
                self.isLoading = false

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    completion(false, error.localizedDescription)
                    return
                }

                guard let uid = result?.user.uid else {
                    completion(false, "User ID not found.")
                    return
                }

                let data: [String: Any] = [
                    "email": email,
                    "phone": phone,
                    "createdAt": Timestamp()
                ]

                Firestore.firestore()
                    .collection("users")
                    .document(uid)
                    .setData(data)

                self.user = result?.user
                self.isGuest = false
                completion(true, nil)
            }
        }
    }

    // MARK: - Sign In
    func signIn(
        email: String,
        password: String,
        completion: @escaping (Bool, String?) -> Void
    ) {
        errorMessage = ""

        guard !email.isEmpty, !password.isEmpty else {
            completion(false, "Please fill in all fields.")
            return
        }

        isLoading = true

        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            Task { @MainActor in
                self.isLoading = false

                if let error = error {
                    completion(false, error.localizedDescription)
                } else {
                    self.user = result?.user
                    self.isGuest = false
                    completion(true, nil)
                }
            }
        }
    }

    // MARK: - Sign Out
    func signOut() {
        try? Auth.auth().signOut()
        user = nil
        isGuest = false
    }
}
