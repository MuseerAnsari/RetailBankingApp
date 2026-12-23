//
//  LoginUseCase.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Validates credentials before delegating authentication to the repository.
struct LoginUseCase {

    private let repository: AuthenticationRepository

    init(repository: AuthenticationRepository) {
        self.repository = repository
    }

    /// Authenticates a user after rejecting blank username or password values.
    func execute(username: String, password: String) async throws {

        guard !username.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty else {
            throw LoginError.emptyUsername
        }

        guard !password.isEmpty else {
            throw LoginError.emptyPassword
        }

        try await repository.login(
            username: username,
            password: password
        )
    }
}

/// Errors that can be shown when login validation or authentication fails.
enum LoginError: LocalizedError {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter your username."
        case .emptyPassword:
            return "Please enter your password."
        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}
