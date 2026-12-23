//
//  LoginViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

@MainActor
@Observable
final class LoginViewModel {

    var username = "testuser"
    var password = "Password123"
    var errorMessage: String?
    var isLoading = false

    private let loginUseCase: LoginUseCase
    private let coordinator: AppCoordinator

    init(
        loginUseCase: LoginUseCase,
        coordinator: AppCoordinator
    ) {
        self.loginUseCase = loginUseCase
        self.coordinator = coordinator
    }

    func login() async {

        // Prevent multiple login requests.
        guard !isLoading else { return }

        errorMessage = nil
        isLoading = true

        defer {
            isLoading = false
        }

        do {
            try await loginUseCase.execute(
                username: username,
                password: password
            )

            // Authentication succeeded.
            // Ask the coordinator to display Home.
            coordinator.showHome()

        } catch {
            // Display authentication or validation errors.
            errorMessage = error.localizedDescription
        }
    }
}
