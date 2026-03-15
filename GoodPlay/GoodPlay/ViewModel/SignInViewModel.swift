//
//  SignInViewModel.swift
//  GoodPlay
//
//  Created by Guyvenson Cadet on 3/10/26.
//

import Foundation
import Combine

class SignInViewModel: ObservableObject {

    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var email: String? = nil
    @Published var password: Bool = false

    init() {

    }

    private var validateEmail:AnyPublisher<Bool, Never> {
        Just(email?.isEmpty == false)
            .eraseToAnyPublisher()
    }
}
