//
//  CO2ResultView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 02/01/2026.
//

import SwiftUI

struct CO2ResultView: View {

    let co2Saved: Double
    @Binding var selectedTab: Int   // controls TabView
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 25) {

            Text("🌍 Thank You!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("You contributed for the good 🌱")
                .font(.headline)
                .foregroundColor(.secondary)

            Text("\(co2Saved, specifier: "%.2f") kg CO₂")
                .font(.system(size: 42))
                .fontWeight(.bold)
                .foregroundColor(.green)

            Text("saved from the environment")
                .font(.subheadline)

            Button("Go to Home") {
                selectedTab = 0   // Home tab
                dismiss()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
    }
}
