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

            // Brand background.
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
            }
        }
    }
}

