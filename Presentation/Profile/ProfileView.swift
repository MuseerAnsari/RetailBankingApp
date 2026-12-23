//
//  ProfileView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct ProfileView: View {
    
    @State private var showLogoutConfirmation = false
    let viewModel: ProfileViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading profile...")
                } else if let error = viewModel.errorMessage {
                    errorView(message: error)
                } else if let customer = viewModel.customer {
                    profileContent(customer)
                } else {
                    ContentUnavailableView("No Profile Available", systemImage: "person.crop.circle")
                }
            }
            .navigationTitle("My Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .destructive) {
                        showLogoutConfirmation = true
                    } label: {
                        Label("Logout", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .confirmationDialog(
                "Are you sure you want to logout?",
                isPresented: $showLogoutConfirmation,
                titleVisibility: .visible
            ) {
                Button("Logout", role: .destructive) {
                    viewModel.logout()
                }
                Button("Cancel", role: .cancel) {}
            }
        }
        .task {
            await viewModel.loadProfile()
        }
    }
    
    private func profileContent(_ customer: Customer) -> some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // Customer information
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 70))
                        .foregroundStyle(.blue)
                    
                    Text(customer.name)
                        .font(.title2.bold())
                    
                    Text("@\(customer.username)")
                        .foregroundStyle(.secondary)
                    
                    Text(customer.email)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                
                // Address information
                profileSection(
                    title: "Address",
                    icon: "location.fill"
                ) {
                    profileRow("Street", customer.address.street)
                    profileRow("Suite", customer.address.suite)
                    profileRow("City", customer.address.city)
                    profileRow("Zip Code", customer.address.zipcode)
                }
                
                // Contact information
                profileSection(
                    title: "Contact",
                    icon: "phone.fill"
                ) {
                    profileRow("Phone", customer.phone)
                    profileRow("Website", customer.website)
                }
            }
            .padding()
        }
    }
    
    private func profileSection<Content: View>(
        title: String,
        icon: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Label(title, systemImage: icon)
                .font(.headline)
            
            Divider()
            
            content()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
    private func profileRow(
        _ title: String,
        _ value: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(value)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
