//
//  BankAccount.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

// Represents a bank account displayed on the Home screen.
struct BankAccount: Identifiable, Hashable {
    let id: String
    let accountName: String
    let accountNumber: String
    let balance: Decimal
    let accountType: AccountType

    enum AccountType {
        case current
        case savings
        case creditCard
    }

    // Credit card balances represent outstanding amounts.
    var isCreditCard: Bool {
        accountType == .creditCard
    }

    /// Returns only the non-sensitive digits used in accessibility text.
    var lastFourDigits: String {
        String(accountNumber.suffix(4))
    }
}
