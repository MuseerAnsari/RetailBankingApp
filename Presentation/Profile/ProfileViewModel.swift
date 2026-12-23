//
//  ProfileViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 24/12/26.
//

import Foundation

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
    
    func loadProfile() async {
        await customerStore.loadCustomerIfNeeded()
    }
    
    func retry() async {
        await customerStore.refreshCustomer()
    }
    
    // Handle logout through the app coordinator.
    func logout() {
        customerStore.clearUser()
        coordinator.logout()
    }
}
