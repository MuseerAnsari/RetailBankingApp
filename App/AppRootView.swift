//
//  AppRootView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//


import SwiftUI

@MainActor
struct AppRootView: View {

    // Owns the application's root navigation state.
    @State private var coordinator: AppCoordinator

    // Keep one LoginViewModel instance during the root view's lifetime.
    @State private var loginViewModel: LoginViewModel
    
    @State private var homeViewModel: HomeViewModel

    init() {

        let coordinator = AppCoordinator()
        let dependencies = AppDependencies()

        _coordinator = State(
            initialValue: coordinator
        )

        _loginViewModel = State(
            initialValue: dependencies.makeLoginViewModel(
                coordinator: coordinator
            )
        )
        
        _homeViewModel = State(
            initialValue: dependencies.makeHomeViewModel()
        )
    }

    var body: some View {

        Group {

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
        
        // No artificial delay or unnecessary network request.
        // For this assignment, there is no persisted session.
        coordinator.showLogin()
    }
    
}

