//
//  MainTabView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct MainTabView: View {
    
    @State private var selectedTab = 0

    let viewModel: HomeViewModel
    let profileViewModel: ProfileViewModel
    let coordinator: AppCoordinator
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            // Existing dashboard.
            HomeView(
                viewModel: viewModel,
                appCoordinator: coordinator
            )
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            
            // Payments placeholder.
            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
            
            // Cards placeholder.
            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard")
                }
            
            // Profile Basic Info.
            ProfileView(viewModel: profileViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
    }
}
