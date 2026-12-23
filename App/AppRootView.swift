//
//  AppRootView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//


import SwiftUI

@MainActor
// Entry point for managing the application's root-level navigation and shared ViewModels.
struct AppRootView: View {

    // Maintains the application's root navigation state.
    @State private var coordinator: AppCoordinator

    // Shared ViewModel instances owned by the root view.
    // They remain alive while AppRootView is alive.
    @State private var loginViewModel: LoginViewModel
    @State private var homeViewModel: HomeViewModel

    init() {

        let coordinator = AppCoordinator()
        let dependencies = AppDependencies()
        
        // Store the coordinator in SwiftUI-managed state.
        _coordinator = State(initialValue: coordinator)
        _loginViewModel = State(initialValue: dependencies.makeLoginViewModel(coordinator: coordinator))
        _homeViewModel = State(initialValue: dependencies.makeHomeViewModel())
    }

    var body: some View {

        Group {
            // Render the appropriate screen based on the current route.
            switch coordinator.route {
                
            case .splash:
                SplashView()
                
            case .login:
                LoginView(viewModel: loginViewModel)

            case .home:
                MainTabView(
                    viewModel: homeViewModel,
                    coordinator: coordinator
                )
            }
        }
        // Animate transitions between Login and Home.
        .animation(.easeInOut, value: coordinator.route)
        
        // Start application initialization when the root appears.
        .task {
            await initializeApplication()
        }
    }
    
    @MainActor
    private func initializeApplication() async {
        
        // No persisted authentication session is required
        // for the current assignment, so show the login screen.
        coordinator.showLogin()
    }
    
}

