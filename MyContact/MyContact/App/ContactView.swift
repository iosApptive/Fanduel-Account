//
//  ContentView.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import SwiftUI

struct ContactView: View {
    @StateObject private var viewModel = ContactViewModel(ContactManager())
    @State private var isPresented:Bool = false
    //MARK: - BODY
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.contacts) { contact in
                    NavigationLink(destination: ContactDetailView(contact: contact)) {
                        ContactRow(item: contact)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // shows new contact view for adding new contact
                        isPresented.toggle()
                    } label: {
                        Image(systemName: "plus")
                    }

                }
            }
            .sheet(isPresented: $isPresented) {
                NewContactView()
                    .presentationDetents([.medium])
            }
        }
    }
}

#Preview {
    ContactView()
}

struct ContactRow:View {
    let item:Contact
    var body: some View {
        VStack(alignment:.leading){
            Text(item.name.capitalized)
            Text(item.email)
                .foregroundStyle(.gray)
        }
    }
}
