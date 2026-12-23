//
//  AccountDetailsView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct AccountDetailsView: View {

    let account: BankAccount

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // Account balance section.
                VStack(spacing: 12) {
                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 32))
                        .foregroundStyle(.blue)

                    Text(account.accountName)
                        .font(.title2.bold())

                    Text(account.accountNumber)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(
                        account.balance,
                        format: .currency(code: "GBP")
                    )
                    .font(.system(size: 32, weight: .bold))
                    .padding(.top, 8)
                }
                .frame(maxWidth: .infinity)
                .padding(24)
                .background(.blue.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                // Account information section.
                VStack(alignment: .leading, spacing: 16) {
                    Text("Account Information")
                        .font(.headline)

                    detailRow(
                        title: "Account Name",
                        value: account.accountName
                    )

                    detailRow(
                        title: "Account Number",
                        value: account.accountNumber
                    )

                    detailRow(
                        title: "Available Balance",
                        value: account.balance.formatted(
                            .currency(code: "GBP")
                        )
                    )
                }
                .padding()
                .background(.secondary.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Account Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Reusable row for displaying account information.
    private func detailRow(
        title: String,
        value: String
    ) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.medium)
                .multilineTextAlignment(.trailing)
        }
    }
}
