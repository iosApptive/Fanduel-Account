//
//  ContactViewModel.swift
//  MyContact
//
//  Created by Guyvenson Cadet on 3/11/26.
//

import Foundation
import Combine
import SwiftUI

final class ContactViewModel:ObservableObject {

    private let manager:ContactManager

    var contacts: [Contact] {
        return manager.contacts
    }

    init(_ manager:ContactManager) {
        self.manager = manager
    }
}



class MyStructViewModel: ObservableObject {

    init() {
        print("MyViewModel Init")
    }
}


struct MyStruct:View {

    @StateObject private var viewModel = MyStructViewModel()
    @State var isActive:Bool = false

    init() {
        print("MyStruct Init")
    }

    var body: some View {
        Text("Hello, World!")
            .onAppear {
                guard let url = URL(string: "pass a url here") else { return }
                fetchData(from: url)
            }
            .onTapGesture {
                isActive.toggle()
            }
    }

    func fetchData(from url:URL) {
        print("fetchData")
    }
}


final class IsSendable: @unchecked Sendable {
    var name:String

    let lock = DispatchQueue(label: "inSendable")

    init(name: String) {
        self.name = name
    }

    func update(name:String) {
        lock.async {
            self.name = name
        }
    }

}
