//
//  HomeViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

@MainActor
@Observable
final class HomeViewModel {

    // MARK: - UI State

    private(set) var customer: Customer?
    private(set) var accounts: [BankAccount] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    // MARK: - Dependencies

    private let getCustomerUseCase: GetCustomerUseCase

    init(getCustomerUseCase: GetCustomerUseCase) {
        self.getCustomerUseCase = getCustomerUseCase

        // Account information is currently provided locally.
        self.accounts = MockAccountData.accounts
    }

    // MARK: - Data Loading

    func loadDashboard() async {
        // Avoid duplicate requests while loading or after successful loading.
        guard !isLoading, customer == nil else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await getCustomerUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Retry

    func retry() async {
        await loadDashboard()
    }
}
