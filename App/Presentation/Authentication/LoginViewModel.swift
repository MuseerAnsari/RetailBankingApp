//
//  LoginViewModel.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Coordinates login form state and authentication actions for the login screen.
@MainActor
@Observable
final class LoginViewModel {

    var username = ""
    var password = ""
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

    /// Attempts login and starts an application session on success.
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

            // Authentication succeeded. Persist the session and display Home.
            coordinator.startSession()

        } catch is CancellationError {
            // A cancelled task is not a failed login attempt.
        } catch {
            // Display authentication or validation errors.
            errorMessage = error.localizedDescription
        }
    }
}
