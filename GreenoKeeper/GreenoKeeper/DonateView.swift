//
//  DonateView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 02/01/2026.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore

struct DonateView: View {

    @State private var material = "Plastic"
    @State private var weight = ""
    @State private var method = "Pick Up"
    @State private var date = Date()
    @State private var timeSlot = "9 AM - 12 PM"
    @State private var address = ""
    @State private var co2Saved = 0.0
    @State private var errorMessage = ""
    @State private var showCO2Alert = false
    @State private var goHome = false // triggers navigation to HomeView

    let materials = ["Plastic", "Paper", "Metal", "Glass"]
    let methods = ["Pick Up", "Drop Off"]
    let timeSlots = ["9 AM - 12 PM", "12 PM - 3 PM", "3 PM - 6 PM", "6 PM - 9 PM"]

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // Leaf on top
                Text("🌱")
                    .font(.system(size: 50))
                    .padding(.top)

                // Title
                Text("Schedule Donation")
                    .font(.system(size: 22, weight: .bold))
                    .frame(maxWidth: .infinity, alignment: .center)

                Form {
                    Section(header: Text("Material")) {
                        Picker("Material", selection: $material) {
                            ForEach(materials, id: \.self) { Text($0) }
                        }
                        TextField("Weight (kg)", text: $weight)
                            .keyboardType(.decimalPad)
                    }

                    Section(header: Text("Collection Method")) {
                        Picker("Method", selection: $method) {
                            ForEach(methods, id: \.self) { Text($0) }
                        }
                        .pickerStyle(.segmented)

                        if method == "Pick Up" {
                            TextField("Pickup Address", text: $address)
                        } else {
                            Text("📍 Drop-off Address:")
                                .fontWeight(.semibold)
                            Text("Etihad Tower, Abu Dhabi")
                                .foregroundColor(.secondary)
                        }
                    }

                    Section(header: Text("Schedule")) {
                        DatePicker("Date", selection: $date, displayedComponents: .date)
                        Picker("Time Slot", selection: $timeSlot) {
                            ForEach(timeSlots, id: \.self) { Text($0) }
                        }
                    }

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }

                    Button("Confirm Donation") {
                        confirmDonation()
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(10)
                }

                // Hidden NavigationLink to HomeView
                NavigationLink("", destination: HomeView(), isActive: $goHome)
                    .hidden()
            }
            .alert("Donation Confirmed", isPresented: $showCO2Alert) {
                Button("Go to Home") {
                    goHome = true // Navigate to HomeView
                    resetForm()    // Reset all fields for next donation
                }
            } message: {
                Text("You saved \(co2Saved, specifier: "%.2f") kg CO₂ 🌱")
            }
        }
    }

    // MARK: - Donation Logic
    func confirmDonation() {
        guard let kg = Double(weight), kg > 0 else {
            errorMessage = "Enter a valid weight"
            return
        }

        calculateCO2(kg)
        saveDonation(kg)
        showCO2Alert = true
    }

    func calculateCO2(_ kg: Double) {
        let factors = ["Plastic": 6.0, "Paper": 3.3, "Metal": 9.1, "Glass": 0.7]
        co2Saved = kg * (factors[material] ?? 0)
    }

    func saveDonation(_ kg: Double) {
        guard let uid = Auth.auth().currentUser?.uid else { return }

        Firestore.firestore().collection("donations").addDocument(data: [
            "userId": uid,
            "material": material,
            "weight": kg,
            "co2Saved": co2Saved,
            "method": method,
            "address": method == "Pick Up" ? address : "Etihad Tower, Abu Dhabi",
            "timeSlot": timeSlot,
            "timestamp": Timestamp()
        ])
    }

    // MARK: - Reset Form for next donation
    func resetForm() {
        material = "Plastic"
        weight = ""
        method = "Pick Up"
        date = Date()
        timeSlot = "9 AM - 12 PM"
        address = ""
        co2Saved = 0.0
        errorMessage = ""
    }
}
