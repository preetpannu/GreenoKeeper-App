//
//  HistoryView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 05/01/2026.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct HistoryView: View {

    @State private var donations: [Donation] = []
    @State private var isLoading = true
    @State private var totalCO2 = 0.0

    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {

                VStack(spacing: 6) {
                    Text("Total CO₂ Saved")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("\(totalCO2, specifier: "%.2f") kg")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
                .padding(.top)

                Divider()

                List {
                    if isLoading {
                        HStack {
                            Spacer()
                            ProgressView("Loading...")
                            Spacer()
                        }
                    } else if donations.isEmpty {
                        HStack {
                            Spacer()
                            Text("No donations yet 🌱")
                                .foregroundColor(.secondary)
                            Spacer()
                        }
                    } else {
                        ForEach(donations) { donation in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text(donation.material)
                                        .font(.headline)
                                    Spacer()
                                    Text("\(donation.co2Saved, specifier: "%.2f") kg CO₂")
                                        .foregroundColor(.green)
                                }

                                Text("Weight: \(donation.weight, specifier: "%.1f") kg")
                                    .font(.subheadline)

                                Text(donation.date, style: .date)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                .listStyle(.plain)
            }
            .onAppear {
                loadHistory()
            }
            .navigationTitle("History")
        }
    }

    func loadHistory() {
        guard let uid = Auth.auth().currentUser?.uid else {
            isLoading = false
            return
        }

        Firestore.firestore()
            .collection("donations")
            .whereField("userId", isEqualTo: uid)
            .getDocuments { snapshot, error in
                DispatchQueue.main.async {
                    isLoading = false
                    guard let documents = snapshot?.documents, error == nil else { return }

                    donations = documents.compactMap { doc in
                        let data = doc.data()
                        return Donation(
                            id: doc.documentID,
                            material: data["material"] as? String ?? "",
                            weight: data["weight"] as? Double ?? 0,
                            co2Saved: data["co2Saved"] as? Double ?? 0,
                            date: (data["timestamp"] as? Timestamp)?.dateValue() ?? Date()
                        )
                    }

                    totalCO2 = donations.reduce(0) { $0 + $1.co2Saved }
                }
            }
    }
}

struct Donation: Identifiable {
    let id: String
    let material: String
    let weight: Double
    let co2Saved: Double
    let date: Date
}
