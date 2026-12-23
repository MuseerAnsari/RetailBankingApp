//
//  CustomerStore.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 24/12/26.
//

import Foundation
import Observation

/// Owns the customer data shared by customer-facing screens.
///
/// The store serializes loading state and exposes the last error so multiple
/// views can present consistent customer information and retry behavior.
@MainActor
@Observable
final class CustomerStore {

    private(set) var customer: Customer?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let getCustomerUseCase: GetCustomerUseCase

    init(getCustomerUseCase: GetCustomerUseCase) {
        self.getCustomerUseCase = getCustomerUseCase
    }

    // Fetch only when customer data is not already available.
    func loadCustomerIfNeeded() async {
        guard customer == nil, !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await getCustomerUseCase.execute()
        } catch is CancellationError {
            // Cancellation is expected when a view disappears; do not show it as an error.
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // Explicitly refresh customer information when required.
    func refreshCustomer() async {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await getCustomerUseCase.execute()
        } catch is CancellationError {
            // Cancellation is expected when a view disappears; do not show it as an error.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    /// Removes the cached customer after the authenticated session ends.
    func clearUser() {
        customer = nil
    }
    
}
