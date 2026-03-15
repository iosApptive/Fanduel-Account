//
//  SignUpView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import SwiftUI

struct SignUpView: View {
    // MARK: - PROPERTY
    @Environment(AuthViewModel.self) var viewModel
    // MARK: - BODY
    var body: some View {
        // MARK: - BINDING
        @Bindable var viewModel = viewModel
        ScrollView {
            VStack(alignment:.leading) {
                Text("Welcome to instagram")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Create a new account")
                    .foregroundStyle(.gray)
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity,alignment: .leading)

            // MARK: - INPUTS
            TextField("Firstname", text: $viewModel.email)
                .textFieldStyle()
            TextField("Lastname", text: $viewModel.password)
                .textFieldStyle()

            // MARK: - ACTION
            NavigationLink {
                AddProfileImageView()
            } label: {
                Text("Continue")
                    .buttonStyle()
            }

        }
    }
}

#Preview {
    SignUpView()
        .environment(AuthViewModel(AuthManager()))
}
