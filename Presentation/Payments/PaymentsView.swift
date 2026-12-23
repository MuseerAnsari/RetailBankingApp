//
//  PaymentsView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct PaymentsView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 45))
                    .foregroundStyle(.blue)

                Text("Payments")
                    .font(.title2.bold())

                Text("Your payment activity will appear here.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Payments")
        }
    }
}

