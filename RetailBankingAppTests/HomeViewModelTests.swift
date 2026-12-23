//
//  HomeViewModelTests.swift
//  RetailBankingAppTests
//
//  Created by Museer Ansari on 23/12/26.
//

import Testing
@testable import RetailBankingApp

// Fake repository simulates API responses without internet access.
final class FakeCustomerRepository: CustomerRepository {

    var result: Result<Customer, Error> = .failure(
        CustomerRepositoryError.customerNotFound
    )

    func getCustomer() async throws -> Customer {
        try result.get()
    }
}

@Suite("Home ViewModel Tests")
struct HomeViewModelTests {

    @Test("Dashboard loads customer information successfully")
    @MainActor
    func loadDashboardSuccessfully() async {

        // Arrange
        let expectedCustomer = Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz"
        )

        let repository = FakeCustomerRepository()
        repository.result = .success(expectedCustomer)

        let useCase = GetCustomerUseCase(repository: repository)

        let viewModel = HomeViewModel(
            getCustomerUseCase: useCase
        )

        // Act
        await viewModel.loadDashboard()

        // Assert
        #expect(viewModel.customer?.name == "Leanne Graham")
        #expect(viewModel.customer?.username == "Bret")
        #expect(viewModel.customer?.email == "Sincere@april.biz")

        #expect(!viewModel.isLoading)
        #expect(viewModel.errorMessage == nil)

        // Locally mocked accounts should be available.
        #expect(viewModel.accounts.count == 3)
    }

    @Test("Dashboard handles API failure")
    @MainActor
    func loadDashboardHandlesFailure() async {

        // Arrange
        let repository = FakeCustomerRepository()
        repository.result = .failure(
            CustomerRepositoryError.customerNotFound
        )

        let useCase = GetCustomerUseCase(repository: repository)

        let viewModel = HomeViewModel(
            getCustomerUseCase: useCase
        )

        // Act
        await viewModel.loadDashboard()

        // Assert
        #expect(viewModel.customer == nil)
        #expect(viewModel.errorMessage != nil)
        #expect(!viewModel.isLoading)

        // Local account data should remain available.
        #expect(viewModel.accounts.count == 3)
    }
}
