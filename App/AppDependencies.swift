//
//  AppDependencies.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

@MainActor
final class AppDependencies {
    
    private let loginUseCase: LoginUseCase
    private let getCustomerUseCase: GetCustomerUseCase
    let customerStore: CustomerStore
    
    init() {
        
        // Create authentication repository.
        let authenticationRepository = MockAuthenticationRepository()
        // Inject repository into the login use case.
        self.loginUseCase = LoginUseCase(repository: authenticationRepository)
        
        let networkClient = NetworkClient()
        let customerAPIService = CustomerAPIService(networkClient: networkClient)
        let customerRepository = CustomerRepositoryImpl(apiService: customerAPIService)
        self.getCustomerUseCase = GetCustomerUseCase(repository: customerRepository)
        self.customerStore = CustomerStore(getCustomerUseCase: getCustomerUseCase)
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
    
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(customerStore: customerStore)
    }
    
    func makeProfileViewModel(
        coordinator: AppCoordinator
    ) -> ProfileViewModel {
        ProfileViewModel(customerStore: customerStore, coordinator: coordinator
        )
    }
    
}
