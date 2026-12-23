//
//  ErrorView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct ErrorView: View {

    let title: String
    let message: String
    let buttonTitle: String
    let onRetry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label(
                title,
                systemImage: "exclamationmark.triangle"
            )
        } description: {
            Text(message)
        } actions: {
            Button(buttonTitle, action: onRetry)
                .buttonStyle(.borderedProminent)
        }
    }
}
