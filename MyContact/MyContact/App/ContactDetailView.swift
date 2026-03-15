//
//  ContactDetailView.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import SwiftUI

struct ContactDetailView: View {
    let contact: Contact
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ContactDetailView(contact:.init(name: "GC", email: "GC@gmail.com"))
}
