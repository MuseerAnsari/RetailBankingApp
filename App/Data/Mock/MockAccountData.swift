//
//  MockAccountData.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

enum MockAccountData {
    // Local account data used for only coding assessment.
    static let accounts: [BankAccount] = [
        BankAccount(
            id: "1",
            accountName: "Current Account",
            accountNumber: "****1234",
            balance: Decimal(string: "5250.00") ?? .zero,
            accountType: .current
        ),

        BankAccount(
            id: "2",
            accountName: "Savings Account",
            accountNumber: "****5678",
            balance: Decimal(string: "12750.00") ?? .zero,
            accountType: .savings
        ),

        BankAccount(
            id: "3",
            accountName: "Credit Card",
            accountNumber: "****9012",
            balance: Decimal(string: "1200.00") ?? .zero,
            accountType: .creditCard
        )
    ]
}
