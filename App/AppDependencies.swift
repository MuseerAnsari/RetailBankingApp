//
//  AppDependencies.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

@MainActor
final class AppDependencies {

    private let loginUseCase: LoginUseCase

    init() {

        // Create authentication repository.
        let authenticationRepository =
            MockAuthenticationRepository()

        // Inject repository into the login use case.
        self.loginUseCase = LoginUseCase(
            repository: authenticationRepository
        )
    }

    /// Creates LoginViewModel with its required dependencies.
    func makeLoginViewModel(
        coordinator: AppCoordinator
    ) -> LoginViewModel {

        LoginViewModel(
            loginUseCase: loginUseCase,
            coordinator: coordinator
        )
    }
}
