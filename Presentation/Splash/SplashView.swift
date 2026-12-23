//
//  SplashView.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import SwiftUI

struct SplashView: View {

    var body: some View {

        ZStack {

            // Banking brand background.
            Color.blue
                .ignoresSafeArea()

            VStack(spacing: 16) {

                // Temporary banking logo.
                Image(systemName: "building.columns.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.white)

                Text("Retail Banking")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("Banking made simple")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
    }
}

