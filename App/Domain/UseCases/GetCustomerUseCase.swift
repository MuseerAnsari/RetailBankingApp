//
//  GetCustomerUseCase.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

/// Retrieves the signed-in customer's domain entity.
struct GetCustomerUseCase {

    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    /// Loads customer data through the repository abstraction.
    func execute() async throws -> Customer {
        try await repository.getCustomer()
    }
}
