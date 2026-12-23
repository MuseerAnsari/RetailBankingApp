//
//  GetCustomerUseCase.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

struct GetCustomerUseCase {

    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    func execute() async throws -> Customer {
        try await repository.getCustomer()
    }
}
