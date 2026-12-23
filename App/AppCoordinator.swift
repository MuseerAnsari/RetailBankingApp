//
//  AppCoordinator.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Represents the root navigation state of the application.
enum AppRoute {
    case splash
    case login
    case home
}

@MainActor
@Observable
final class AppCoordinator {

    /// Determines which root screen should be displayed.
    var route: AppRoute = .splash

    /// Called after successful authentication.
    func showHome() {
        route = .home
    }

    /// Called when the user logs out.
    func showLogin() {
        route = .login
    }
    
    /// Called when the user logs out.
    func logout() {
        route = .login
    }
}
