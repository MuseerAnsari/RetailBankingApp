//
//  HomeViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Provides dashboard state and loading actions for the Home screen.
@MainActor
@Observable
final class HomeViewModel {

    // MARK: - UI State

    private(set) var accounts: [BankAccount] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    // Prevent multiple refresh operations from running simultaneously.
    private(set) var isRefreshing = false
    var customer: Customer? {
        customerStore.customer
    }
    
    // MARK: - Dependencies

    let customerStore: CustomerStore
   
    init(customerStore: CustomerStore) {
        self.customerStore = customerStore

        // Account information is provided locally.
        self.accounts = MockAccountData.accounts
    }

    // MARK: - Data Loading

    /// Loads customer data once for the initial dashboard presentation.
    func loadDashboard() async {
        guard !isLoading, customer == nil else { return }
        
        isLoading = true
        
        await customerStore.loadCustomerIfNeeded()
        
        errorMessage = customerStore.errorMessage
        isLoading = false
    }

    /// Refreshes dashboard data while keeping the existing dashboard visible.
    func refreshDashboard() async {

        // Avoid overlapping initial loading and refresh operations.
        guard !isLoading, !isRefreshing else { return }

        isRefreshing = true
        errorMessage = nil

        defer {
            isRefreshing = false
        }

        await customerStore.refreshCustomer()
        errorMessage = customerStore.errorMessage
    }

    /// Clears a refresh error after it has been acknowledged by the user.
    func clearError() {
        errorMessage = nil
    }

    
    // MARK: - Retry

    /// Retries the initial dashboard load after an error.
    func retry() async {
        await loadDashboard()
    }
}
