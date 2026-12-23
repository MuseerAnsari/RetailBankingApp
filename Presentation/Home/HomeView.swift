//
//  HomeView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct HomeView: View {

    let coordinator: AppCoordinator

    var body: some View {

        VStack(spacing: 20) {

            Image(systemName: "building.columns.fill")
                .font(.system(size: 50))
                .foregroundStyle(.blue)

            Text("Welcome to Retail Banking")
                .font(.title.bold())

            Text("You have successfully logged in.")
                .foregroundStyle(.secondary)

            Button("Logout") {

                // Return to Login when the user logs out.
                coordinator.showLogin()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
