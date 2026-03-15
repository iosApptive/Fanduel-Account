//
//  MarketplaceApp.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import SwiftUI
import Firebase

@main
struct MarketplaceApp: App {

    @State private var viewModel = AuthViewModel()

    init() {
        print("DEBUG: Initializing Firebase")
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if viewModel.cureentUser == nil {
                    SignInView()
                        .environment(viewModel)
                } else {
                    SignUpView()
                }
            }

        }
    }
}


