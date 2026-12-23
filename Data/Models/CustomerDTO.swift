//
//  CustomerDTO.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Represents the customer data received from the API.
struct CustomerDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
