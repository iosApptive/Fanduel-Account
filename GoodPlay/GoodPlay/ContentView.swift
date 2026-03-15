//
//  ContentView.swift
//  GoodPlay
//
//  Created by Guyvenson Cadet on 3/9/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - PROPERTIES
    @State private var isLoading:Bool = false
    @State private var email:String = ""
    // MARK: - BODY
    var body: some View {
        VStack(alignment:.leading,spacing:30) {

            // MARK: - CONTENT

            VStack(alignment:.leading) {
                Text("Welcome Back")
                    .font(.title.bold())
                Text("Please sign in to your account.")
                    .foregroundStyle(.gray)
            }

            VStack {
                TextField("Email", text: $email)
                    .GPTextField()

                SecureField("Password", text: $email)
                    .GPTextField()
            }

            // MARK: ACTION

            GPButton(title: "Sign In",isLoading: isLoading) {
                print(124)
            }

            Button {

            } label: {
                Text("Forgot Password?")
                    .foregroundStyle(.accent)
                    .frame(maxWidth: .infinity,alignment: .trailing)
            }


        }
        .containerRelativeFrame(.vertical)
        .overlay(alignment: .topTrailing) {
            Text("Sign Up")
                .frame(height: 30)
                .padding(.horizontal)
                .background(.accent,in: .rect(cornerRadius: 12))
                .clipped()
                .foregroundStyle(.white)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

struct GPButton:View {
    let title:String
    var isLoading:Bool
    let action:() -> Void
    var body: some View {
        Button {
            action()
        } label: {
            ZStack {
                Text(title)
                    .foregroundStyle(isLoading ? .white : .accent)
                if isLoading {
                    ProgressView()
                        .tint(.white)
                }
            }
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .background(
                isLoading ? .accent : .clear,in:
                        .rect(cornerRadius: 12)
            )
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.accent,lineWidth: 0.15)
            )
        }
        .disabled(isLoading)

    }
}

extension View {
    func GPTextField() -> some View {
        self.frame(height: 55)
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.accent,lineWidth: 0.15)
            )
    }
}
