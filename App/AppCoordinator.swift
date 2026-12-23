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

    private let sessionKey = "isAuthenticated"

    /// Determines which root screen should be displayed.
    var route: AppRoute = .splash

    /// Changes whenever authentication starts or ends, allowing session-bound views to reload.
    private(set) var sessionID = UUID()

    /// Indicates whether a previous login can be restored.
    var hasActiveSession: Bool {
        UserDefaults.standard.bool(forKey: sessionKey)
    }

    /// Called after successful authentication.
    func startSession() {
        UserDefaults.standard.set(true, forKey: sessionKey)
        sessionID = UUID()
        showHome()
    }

    /// Displays the authenticated area without changing session persistence.
    func showHome() {
        route = .home
    }

    /// Displays the login screen.
    func showLogin() {
        route = .login
    }

    /// Called when the user logs out.
    func logout() {
        UserDefaults.standard.removeObject(forKey: sessionKey)
        sessionID = UUID()
        showLogin()
    }
}
