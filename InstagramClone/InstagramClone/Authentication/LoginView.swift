//
//  LoginView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthViewModel.self) var viewModel
    var body: some View {
        @Bindable var viewModel = viewModel
        
        NavigationStack {
            ScrollView {
                VStack(alignment:.leading) {
                    Text("Welcome back")
                        .font(.title)
                        .fontWeight(.semibold)
                    Text("Please login to continue")
                        .foregroundStyle(.gray)
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity,alignment: .leading)

                TextField("Email", text: $viewModel.email)
                    .textFieldStyle()
                TextField("Password", text: $viewModel.password)
                    .textFieldStyle()
                
                Button {
                    viewModel.currentUser.toggle()
                } label: {
                    Text("Sign In")
                        .buttonStyle()
                }

                NavigationLink {
                    SignUpView()
                        .environment(viewModel)
                } label: {
                    HStack {
                        Text("Don't have an account?")
                            .foregroundStyle(.gray)
                        Text("Sign Up")
                            .foregroundStyle(.instagramBlue)
                    }
                }

            }
        }
    }
}

#Preview {
    LoginView()
        .environment(AuthViewModel(AuthManager()))
}
