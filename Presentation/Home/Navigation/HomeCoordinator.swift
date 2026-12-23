//
//  HomeCoordinator.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI
import Observation

@MainActor
@Observable
final class HomeCoordinator {

    // Maintains navigation history for the Home feature.
    var path = NavigationPath()

    func showAccountDetails(_ account: BankAccount) {
        path.append(HomeRoute.accountDetails(account))
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
