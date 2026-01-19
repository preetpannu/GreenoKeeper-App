//
//  NewsView.swift
//  GreenoKeeper
//
//  Created by Preet Pannu on 02/01/2026.
//

import SwiftUI

struct NewsView: View {
    let articles = [
        ("UAE Sustainability Initiatives",
         "https://u.ae/en/information-and-services/environment-and-energy"),
        ("Global Climate Action",
         "https://www.un.org/en/climatechange"),
        ("Recycling & Circular Economy",
         "https://www.worldbank.org/en/topic/circulareconomy")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {


                Image(systemName: "leaf.fill")
                    .font(.system(size: 40)) // increase size
                    .foregroundColor(.green)

                
                Text("Sustainability News")
                    .font(.title)
                    .fontWeight(.bold)

                ForEach(articles, id: \.0) { article in
                    Link(destination: URL(string: article.1)!) {
                        HStack {
                            Text("🌱")
                            Text(article.0)
                                .fontWeight(.medium)
                            Spacer()
                        }
                        .padding()
                        .background(Color.green.opacity(0.15))
                        .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
    }
}
