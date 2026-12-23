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
    let coordinator: AppCoordinator

    var body: some View {
        NavigationStack {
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
                        coordinator.logout()
                    }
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
                accountCard(account)
            }
        }
    }

    // MARK: - Account Card

    private func accountCard(_ account: BankAccount) -> some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(account.accountName)
                        .font(.headline)

                    Text(account.accountNumber)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: accountIcon(for: account))
                    .font(.title2)
                    .foregroundStyle(.blue)
            }

            Divider()

            Text(account.isCreditCard ? "Outstanding Balance" : "Available Balance")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(account.balance, format: .currency(code: "GBP"))
                .font(.title2.bold())
                .accessibilityLabel(
                    "\(account.isCreditCard ? "Outstanding balance" : "Available balance"): \(account.balance.formatted(.currency(code: "GBP")))"
                )
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Account Icon

    private func accountIcon(for account: BankAccount) -> String {
        switch account.accountType {
        case .current:
            return "building.columns"
        case .savings:
            return "banknote"
        case .creditCard:
            return "creditcard"
        }
    }

    // MARK: - Loading State

    private var loadingView: some View {
        ProgressView("Loading your accounts...")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Error State

    private func errorView(message: String) -> some View {
        ContentUnavailableView {
            Label("Unable to Load Dashboard", systemImage: "exclamationmark.triangle")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                Task {
                    await viewModel.retry()
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
