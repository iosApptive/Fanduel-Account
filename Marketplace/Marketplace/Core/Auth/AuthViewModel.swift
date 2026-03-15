//
//  AuthViewModel.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/21/26.
//

import Foundation
import Observation
import FirebaseAuth

@Observable
@MainActor
final class AuthViewModel {

    private let manager = AuthManager()
    var username:String = ""
    var email:String = ""
    var firstName:String = ""
    var lastName:String = ""
    var password:String = ""
    var profileImage:String = ""

    var cureentUser:FirebaseAuth.User? {
        Auth.auth().currentUser
    }

    enum AuthError: Error, LocalizedError {
        case inValidForm
        case profileImage

        var errorDescription: String {
            switch self {
            case .inValidForm:
                return "Please fill all the fields"
            case .profileImage:
                return "Please upload a profile image"
            }
        }
    }

    let authError:AuthError? = nil


    func CreateUser() async throws {

        guard !username.isEmpty,
              !firstName.isEmpty,
              !lastName.isEmpty,
              !password.isEmpty else {
            throw AuthError.inValidForm
        }

        guard !profileImage.isEmpty else {
            throw AuthError.profileImage
        }

        // construct user
        let user = User(
            username: username,
            firstName: firstName,
            lastName: lastName,
            photo: profileImage
        )



    }

    func loginUser() async throws {
        guard !email.isEmpty, !password.isEmpty else {
            throw AuthError.inValidForm
        }
        try await manager.login(email: email, password: password)
    }
}


