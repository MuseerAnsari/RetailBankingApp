//
//  CardsView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct CardsView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "creditcard")
                    .font(.system(size: 45))
                    .foregroundStyle(.blue)

                Text("My Cards")
                    .font(.title2.bold())

                Text("Your debit and credit cards will appear here.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Cards")
        }
    }
}
