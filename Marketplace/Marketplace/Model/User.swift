//
//  User.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/21/26.
//

import Foundation

struct User:Identifiable {
    var id = UUID()
    var username:String
    var firstName:String
    var lastName:String
    let photo:String
}
