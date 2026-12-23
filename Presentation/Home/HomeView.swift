//
//  HomeView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//


import SwiftUI

struct HomeView: View {
    
    // Dependencies are provided by AppRootView.
    let viewModel: HomeViewModel
    let appCoordinator: AppCoordinator
    @State private var homeCoordinator = HomeCoordinator()
    
    var body: some View {
        NavigationStack(path: $homeCoordinator.path) {
            Group {
                if viewModel.isLoading {
                    loadingView
                } else if let errorMessage = viewModel.errorMessage,
                          viewModel.customer == nil {
                    errorView(message: errorMessage)
                } else if let customer = viewModel.customer {
                    dashboardView(customer: customer)
                } else {
                    loadingView
                }
            }
            .navigationTitle("Home")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Logout") {
                        appCoordinator.logout()
                    }
                }
            }
            // Maps Home routes to their destination screens.
            .navigationDestination(for: HomeRoute.self) { route in
                switch route {
                case .accountDetails(let account):
                    AccountDetailsView(account: account)
                }
            }
        }
        
        .task {
            // Fetch customer information when Home first appears.
            await viewModel.loadDashboard()
        }
    }
    
    // MARK: - Dashboard
    
    private func dashboardView(customer: Customer) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // Customer information from the REST API.
                customerSection(customer: customer)
                
                // Account information from local mock data.
                accountsSection
            }
            .padding()
        }
        .refreshable {
            await viewModel.refreshDashboard()
        }
    }
    
    // MARK: - Customer Section
    
    private func customerSection(customer: Customer) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome back,")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text(customer.name)
                .font(.title.bold())
            
            Text("@\(customer.username)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Label(customer.email, systemImage: "envelope")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    // MARK: - Accounts Section
    
    private var accountsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your Accounts")
                .font(.title2.bold())
            
            ForEach(viewModel.accounts) { account in
                AccountCardView(account: account)
                    .onTapGesture {
                        homeCoordinator.showAccountDetails(account)
                    }
            }
        }
    }
    
    // MARK: - Loading State
    
    private var loadingView: some View {
        ProgressView("Loading your accounts...")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Error State
    
    private func errorView(message: String) -> some View {
        ErrorView(
            title: "Unable to Load Dashboard",
            message: message,
            buttonTitle: "Try Again"
        ) {
            Task {
                await viewModel.retry()
            }
        }
    }
}
