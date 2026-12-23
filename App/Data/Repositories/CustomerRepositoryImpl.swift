//
//  CustomerRepositoryImpl.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Adapts the customer API service to the domain repository contract.
final class CustomerRepositoryImpl: CustomerRepository {

    private let apiService: CustomerAPIService

    init(apiService: CustomerAPIService) {
        self.apiService = apiService
    }

    /// Fetches and maps the first available API customer to a domain entity.
    func getCustomer() async throws -> Customer {

        // Fetch all users from the API.
        let customers = try await apiService.fetchCustomers()

        // Select the first user as our mock signed-in customer.
        guard let customerDTO = customers.first else {
            throw CustomerRepositoryError.customerNotFound
        }

        // Convert API DTO into a Domain Entity.
        return CustomerMapper.toDomain(customerDTO)
    }
}

/// Errors raised while translating API customer data into domain data.
enum CustomerRepositoryError: LocalizedError {

    case customerNotFound

    var errorDescription: String? {
        switch self {
        case .customerNotFound:
            return "Customer information not found."
        }
    }
}
