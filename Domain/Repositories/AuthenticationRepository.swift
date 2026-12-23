//
//  AuthenticationRepository.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Abstracts authentication so the domain layer is independent of its data source.
protocol AuthenticationRepository {
    /// Authenticates the supplied credentials or throws an authentication error.
    func login(username: String, password: String) async throws
}
