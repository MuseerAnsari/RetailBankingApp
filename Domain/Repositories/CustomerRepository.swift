//
//  CustomerRepository.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Defines the contract for retrieving customer information.
protocol CustomerRepository {
    func getCustomer() async throws -> Customer
}
