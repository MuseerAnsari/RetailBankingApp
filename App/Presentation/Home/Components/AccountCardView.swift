//
//  AccountCardView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct AccountCardView: View {
    
    let account: BankAccount
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(account.accountName)
                        .font(.headline)
                    
                    Text(account.accountNumber)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: accountIcon(for: account))
                    .font(.title2)
                    .foregroundStyle(.blue)
                    .accessibilityHidden(true)
            }
            
            Divider()
            
            Text(account.isCreditCard ? "Outstanding Balance" : "Available Balance")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(account.balance, format: .currency(code: "GBP"))
                .font(.title2.bold())
                .accessibilityLabel(
                    "\(account.isCreditCard ? "Outstanding balance" : "Available balance"): \(account.balance.formatted(.currency(code: "GBP")))"
                )
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    
    // MARK: - Account Icon
    
    private func accountIcon(for account: BankAccount) -> String {
        switch account.accountType {
        case .current:
            return "building.columns"
        case .savings:
            return "banknote"
        case .creditCard:
            return "creditcard"
        }
    }
    
}
