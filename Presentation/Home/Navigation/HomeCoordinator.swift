//
//  HomeCoordinator.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI
import Observation

/// Owns navigation state for screens presented from Home.
@MainActor
@Observable
final class HomeCoordinator {

    // Maintains navigation history for the Home feature.
    var path = NavigationPath()

    /// Pushes account details for the selected account.
    func showAccountDetails(_ account: BankAccount) {
        path.append(HomeRoute.accountDetails(account))
    }

    /// Clears the Home navigation stack and returns to the dashboard.
    func popToRoot() {
        path = NavigationPath()
    }
}
