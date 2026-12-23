//
//  CustomerStore.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 24/12/26.
//

import Foundation
import Observation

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
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func clearUser() {
        customer = nil
    }
    
}
