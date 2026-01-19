//
//  AccountView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 06/01/2026.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore

struct AccountView: View {

    @EnvironmentObject var authVM: AuthViewModel
    @State private var phoneNumber = "-"
    @State private var showDeleteAlert = false
    @State private var statusMessage = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {

                // Profile Icon
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.green)

                // Title
                Text("Account")
                    .font(.title2)
                    .fontWeight(.bold)

                // Email (Guest-safe)
                Text(authVM.user?.email ?? "Guest User")
                    .foregroundColor(.secondary)

                Divider()

                // Account Details
                VStack(alignment: .leading, spacing: 12) {
                    Label(
                        "Email: \(authVM.user?.email ?? "-")",
                        systemImage: "envelope"
                    )

                    Label(
                        "Phone: \(phoneNumber)",
                        systemImage: "phone"
                    )
                }

                if !statusMessage.isEmpty {
                    Text(statusMessage)
                        .foregroundColor(.green)
                        .font(.caption)
                }

                Spacer()

                // 🔹 Guest → Create Account
                if authVM.isGuest {
                    Button {
                        authVM.signOut()
                    } label: {
                        Text("Create an Account")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }

                // Sign Out (Guest + User)
                Button {
                    authVM.signOut()
                } label: {
                    Text("Sign Out")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                // 🔥 Delete Account (ONLY for logged-in users)
                if authVM.user != nil {
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Text("Delete Account")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .alert("Delete Account?",
                           isPresented: $showDeleteAlert) {
                        Button("Delete", role: .destructive) {
                            deleteAccount()
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("This will permanently delete your account and all associated data.")
                    }
                }
            }
            .padding()
            .onAppear {
                fetchPhone()
            }
        }
    }

    // MARK: - Fetch Phone Number
    private func fetchPhone() {
        guard let uid = authVM.user?.uid else {
            phoneNumber = "-"
            return
        }

        Firestore.firestore()
            .collection("users")
            .document(uid)
            .getDocument { snapshot, _ in
                phoneNumber = snapshot?.data()?["phone"] as? String ?? "-"
            }
    }

    // MARK: - Delete Account (Apple Required)
    private func deleteAccount() {
        guard let user = Auth.auth().currentUser else { return }
        let uid = user.uid
        let db = Firestore.firestore()

        // Delete Firestore data
        db.collection("users").document(uid).delete()
        db.collection("donations")
            .whereField("userId", isEqualTo: uid)
            .getDocuments { snapshot, _ in
                snapshot?.documents.forEach { $0.reference.delete() }
            }

        // Delete Auth account
        user.delete { error in
            if let error = error {
                statusMessage = "Please sign in again to delete account."
                print(error.localizedDescription)
            } else {
                authVM.signOut()
            }
        }
    }
}
