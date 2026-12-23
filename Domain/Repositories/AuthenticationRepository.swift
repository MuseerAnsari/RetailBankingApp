//
//  AuthenticationRepository.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

protocol AuthenticationRepository {
    func login(username: String, password: String) async throws
}
