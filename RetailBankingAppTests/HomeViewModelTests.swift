//
//  HomeViewModelTests.swift
//  RetailBankingAppTests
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

    private func makeCustomer() -> Customer {
        Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz",
            phone: "1-770-736-8031",
            website: "hildegard.org",
            address: Customer.Address(
                street: "Kulas Light",
                suite: "Apt. 556",
                city: "Gwenborough",
                zipcode: "92998-3874"
            )
        )
    }

    @Test("Dashboard loads customer information successfully")
    @MainActor
    func loadDashboardSuccessfully() async {
        let repository = FakeCustomerRepository()
        repository.result = .success(makeCustomer())

        let useCase = GetCustomerUseCase(repository: repository)
        let customerStore = CustomerStore(getCustomerUseCase: useCase)
        let viewModel = HomeViewModel(customerStore: customerStore)

        await viewModel.loadDashboard()

        #expect(viewModel.customer?.name == "Leanne Graham")
        #expect(viewModel.customer?.username == "Bret")
        #expect(viewModel.customer?.email == "Sincere@april.biz")
        #expect(!viewModel.isLoading)
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.accounts.count == 3)
    }

    @Test("Dashboard handles API failure")
    @MainActor
    func loadDashboardHandlesFailure() async {
        let repository = FakeCustomerRepository()
        repository.result = .failure(
            CustomerRepositoryError.customerNotFound
        )

        let useCase = GetCustomerUseCase(repository: repository)
        let customerStore = CustomerStore(getCustomerUseCase: useCase)
        let viewModel = HomeViewModel(customerStore: customerStore)

        await viewModel.loadDashboard()

        #expect(viewModel.customer == nil)
        #expect(viewModel.errorMessage != nil)
        #expect(!viewModel.isLoading)
        #expect(viewModel.accounts.count == 3)
    }

    @Test("Dashboard exposes refresh failures")
    @MainActor
    func refreshDashboardHandlesFailure() async {
        let repository = FakeCustomerRepository()
        repository.result = .success(makeCustomer())

        let useCase = GetCustomerUseCase(repository: repository)
        let customerStore = CustomerStore(getCustomerUseCase: useCase)
        let viewModel = HomeViewModel(customerStore: customerStore)

        await viewModel.loadDashboard()
        repository.result = .failure(CustomerRepositoryError.customerNotFound)
        await viewModel.refreshDashboard()

        #expect(viewModel.customer != nil)
        #expect(viewModel.errorMessage != nil)
        #expect(!viewModel.isRefreshing)
    }

    @Test("Dashboard retry recovers after a failure")
    @MainActor
    func retryRecoversAfterFailure() async {
        let repository = FakeCustomerRepository()
        repository.result = .failure(CustomerRepositoryError.customerNotFound)

        let useCase = GetCustomerUseCase(repository: repository)
        let customerStore = CustomerStore(getCustomerUseCase: useCase)
        let viewModel = HomeViewModel(customerStore: customerStore)

        await viewModel.loadDashboard()
        repository.result = .success(makeCustomer())
        await viewModel.retry()

        #expect(viewModel.customer?.name == "Leanne Graham")
        #expect(viewModel.errorMessage == nil)
        #expect(!viewModel.isLoading)
    }
}
