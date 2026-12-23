//
//  ProfileViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 24/12/26.
//

import Foundation

/// Exposes shared customer state and session actions to the Profile screen.
@MainActor
@Observable
final class ProfileViewModel {
    
    private let customerStore: CustomerStore
    private let coordinator: AppCoordinator
    
    init(customerStore: CustomerStore, coordinator: AppCoordinator) {
        self.customerStore = customerStore
        self.coordinator = coordinator
    }
    
    var customer: Customer? {
        customerStore.customer
    }
    
    var isLoading: Bool {
        customerStore.isLoading
    }
    
    var errorMessage: String? {
        customerStore.errorMessage
    }
    
    /// Loads customer data when the profile is first displayed.
    func loadProfile() async {
        await customerStore.loadCustomerIfNeeded()
    }
    
    /// Refreshes customer data after a failed profile load.
    func retry() async {
        await customerStore.refreshCustomer()
    }
    
    /// Clears shared customer data and ends the application session.
    func logout() {
        customerStore.clearUser()
        coordinator.logout()
    }
}
