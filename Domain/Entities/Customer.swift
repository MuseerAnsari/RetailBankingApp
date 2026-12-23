//
//  Customer.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Represents a customer within the banking application.
struct Customer: Identifiable, Codable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let address: Address

    struct Address: Codable {
        let street: String
        let suite: String
        let city: String
        let zipcode: String
    }
}
