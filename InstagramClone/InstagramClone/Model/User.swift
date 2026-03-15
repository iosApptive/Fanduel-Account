//
//  User.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//

import Foundation

struct User:Identifiable,Equatable,Hashable {
    let id:Int
    let username:String
    let firstName:String
    let lastName:String
    let photo:String
    var bio:String?

    var fullName:String {
        "\(firstName) \(lastName)"
    }

}

extension User {
    static var sample:User {
        User(id: 0,firstName: "Guyvenson", lastName: "Cadet", photo: "image")
    }

    static var samples: [User] = [
        .init(id:0,firstName: "batman", lastName: "darkknight", photo: "image5"),
        .init(id:1,firstName: "spiderman", lastName: "tingling", photo: "image4"),
        .init(id:2,firstName: "the hulk", lastName: "smash", photo: "image3")
    ]
}
