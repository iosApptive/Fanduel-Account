//
//  CommentViewModel.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/14/26.
//

import Foundation
import Observation

@Observable
class CommentViewModel {

    // MARK: - PROPERTY
    let manager: CommentManager
    var user:User
    var comment:String = ""
    var comments: [Comment] {
        manager.comments
    }

    // MARK: - INITIALIZATION
    init(_ manager: CommentManager, user:User) {
        self.manager = manager
        self.user = user
    }

    // MARK: - PUBLIC
    func makeComment(text: String) {

    }

    func likeComment() {

    }

    // MARK: - PRIVATE
}
