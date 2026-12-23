//
//  ProfileView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "person.crop.circle")
                    .font(.system(size: 55))
                    .foregroundStyle(.blue)

                Text("My Profile")
                    .font(.title2.bold())

                Text("Manage your personal information.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Profile")
        }
    }
}
