//
//  Contact.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import Foundation

struct Contact: Identifiable {
    var id = UUID()
    var name: String
    var email: String
    var phone: String?
}
