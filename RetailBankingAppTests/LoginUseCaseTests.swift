//
//  LoginUseCaseTests.swift
//  RetailBankingAppTests
//
//  Created by Museer Ansari on 23/12/26.
//

import Testing
@testable import RetailBankingApp

// Fake repository avoids calling the actual authentication service.
final class FakeAuthenticationRepository: AuthenticationRepository {

    var shouldFail = false
    private(set) var loginCalled = false

    func login(username: String, password: String) async throws {
        loginCalled = true

        if shouldFail {
            throw LoginError.invalidCredentials
        }
    }
}

@Suite("Login Use Case Tests")
struct LoginUseCaseTests {

    @Test("Login succeeds with valid credentials")
    func loginWithValidCredentialsSucceeds() async throws {

        // Arrange
        let repository = await FakeAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        // Act
        try await useCase.execute(
            username: "testuser",
            password: "Password123"
        )

        // Assert
        #expect(repository.loginCalled)
    }

    @Test("Login rejects an empty username")
    func loginWithEmptyUsernameFails() async {

        // Arrange
        let repository = await FakeAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        // Act & Assert
        await #expect(throws: LoginError.emptyUsername) {
            try await useCase.execute(
                username: "",
                password: "Password123"
            )
        }

        // Repository should not be called for invalid input.
        #expect(!repository.loginCalled)
    }

    @Test("Login rejects a whitespace-only username")
    func loginWithWhitespaceUsernameFails() async {
        let repository = await FakeAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        await #expect(throws: LoginError.emptyUsername) {
            try await useCase.execute(
                username: "   ",
                password: "Password123"
            )
        }

        #expect(!repository.loginCalled)
    }

    @Test("Login rejects an empty password")
    func loginWithEmptyPasswordFails() async {
        let repository = await FakeAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        await #expect(throws: LoginError.emptyPassword) {
            try await useCase.execute(
                username: "testuser",
                password: ""
            )
        }

        #expect(!repository.loginCalled)
    }

    @Test("Login propagates repository authentication failures")
    @MainActor
    func loginWithInvalidCredentialsFails() async {
        let repository = FakeAuthenticationRepository()
        repository.shouldFail = true
        let useCase = LoginUseCase(repository: repository)

        await #expect(throws: LoginError.invalidCredentials) {
            try await useCase.execute(
                username: "testuser",
                password: "wrong-password"
            )
        }

        #expect(repository.loginCalled)
    }

    @Test("Logout clears the persisted session")
    @MainActor
    func logoutClearsPersistedSession() {
        let coordinator = AppCoordinator()
        coordinator.startSession()

        #expect(coordinator.hasActiveSession)

        coordinator.logout()

        #expect(!coordinator.hasActiveSession)
        if case .login = coordinator.route {
            #expect(true)
        } else {
            Issue.record("Logout should return to the login route.")
        }
    }
}
