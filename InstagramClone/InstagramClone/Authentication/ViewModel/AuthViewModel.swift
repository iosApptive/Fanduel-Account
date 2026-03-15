//
//  AuthViewModel.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import Foundation
import Observation

@Observable
class AuthViewModel {

    var username:String = ""
    var fisrtName:String = ""
    var lastName:String = ""
    var email:String = ""
    var password:String = ""
    var RePassword:String = ""

    var currentUser:Bool = false

    var isLoggedIn:Bool {
        currentUser == !currentUser
    }

    let manager:AuthManager

    init(_ manager:AuthManager) {
        self.manager = manager
    }


    func login() {
        manager.login(with: username, password: password)
    }

   
}
