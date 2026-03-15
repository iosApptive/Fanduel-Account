//
//  NewTaskView.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import SwiftUI

struct NewContactView: View {
    @StateObject private var viewModel = NewContactViewModel(ContactManager())
    @Environment(\.dismiss) var dismiss
    // MARK: -BODY
    var body: some View {
        VStack {
            HStack {
                Image(systemName: "xmark")
                    .onTapGesture {
                        dismiss()
                    }
                Text("Add Contact")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                Text("Done")
                    .foregroundStyle(.blue)
                    .onTapGesture {
                        dismiss()
                    }
            }
            .padding()

            VStack(spacing:16) {

                TextField("Fullname", text: $viewModel.name)
                    .contactTextFieldStyle()
                TextField("email", text: $viewModel.email)
                    .contactTextFieldStyle()
            }

            Button {
                viewModel.saveContact()
            } label: {
                Text("Add")
                    .contactButtonStyle()
            }
            .disabled(!viewModel.validateForm())


            Spacer()

        }
        .padding(.top)
    }
}

#Preview {
    NewContactView()
}

extension View {
    func contactTextFieldStyle() -> some View {
        self.frame(maxWidth: .infinity)
            .frame(height: 44)
            .padding(.horizontal)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(lineWidth: 0.15)
            )
            .padding(.horizontal)
    }

    func contactButtonStyle() -> some View {
        self.frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .frame(height: 44)
            .padding(.horizontal)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .foregroundColor(.blue)
            )
            .padding()
    }
}
