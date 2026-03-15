//
//  PostViewModel.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import Foundation
import Observation

@Observable
class HomeViewModel {

    // MARK: - property

    private let manager: PostManager
    var posts: [Post] {
        manager.makePost()
    }

    init(_ manager: PostManager) {
        self.manager = manager
    }


    func fetchUser(for post: Post) -> User {
        manager.fetchUser(for: post)
    }
}
