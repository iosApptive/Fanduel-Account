//
//  NewContactViewModel.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import Foundation
import Combine

class NewContactViewModel: ObservableObject {

    @Published var name: String = ""
    @Published var email: String = ""
    @Published var phone: String? = nil

    private let manager:ContactManager

    init(_ manager:ContactManager) {
        self.manager = manager
    }

    func saveContact() {
        // makes sure name and email or not empty
        guard !name.isEmpty, !email.isEmpty else { return }
        // contact to be added
        let newContact = Contact(name: name, email: email)
        // adding or inserting new contact
        manager.addContact(newContact)
    }

    func validateForm() -> Bool {
        return !name.isEmpty && !email.isEmpty
    }
}
