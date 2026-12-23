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
    }

    
    // MARK: - Retry

    func retry() async {
        await loadDashboard()
    }
}
