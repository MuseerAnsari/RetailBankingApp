//
//  MockAuthenticationRepository.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

struct MockAuthenticationRepository: AuthenticationRepository {

    func login(username: String, password: String) async throws {

        guard username == "testuser",
              password == "Password123" else {
            throw LoginError.invalidCredentials
        }
    }
}
