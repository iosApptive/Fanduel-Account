//
//  ContactManger.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import Foundation
import Observation

@Observable
class ContactManager {

    var contacts: [Contact] = []

    func addContact(_ contact: Contact) {
        contacts.append(contact)
    }

}
