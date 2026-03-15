//
//  InstagramCloneApp.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//

import SwiftUI

@main
struct InstagramCloneApp: App {
    @State private var viewModel = HomeViewModel(PostManager())

    @State private var authViewModel = AuthViewModel(AuthManager())

    var body: some Scene {
        WindowGroup {
            if authViewModel.isLoggedIn {
                HomeView()
                    .environment(viewModel)
            } else {
                LoginView()
                    .environment(authViewModel)
            }
        }
    }
}
