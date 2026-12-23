//
//  CustomerAPIService.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Provides customer-specific API operations.
final class CustomerAPIService {

    private let networkClient: NetworkClient

    // Dependency injection allows us to replace the network client in tests.
    init(networkClient: NetworkClient) {
        self.networkClient = networkClient
    }

    /// Fetches the customer list from JSONPlaceholder.
    func fetchCustomers() async throws -> [CustomerDTO] {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw NetworkError.invalidURL
        }

        return try await networkClient.get(
            from: url,
            as: [CustomerDTO].self
        )
    }
}
