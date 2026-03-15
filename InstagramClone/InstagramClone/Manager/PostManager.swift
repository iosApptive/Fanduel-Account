//
//  PostManager.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import Foundation

class PostManager {

    func makePost() -> [Post] {
        Post.posts
    }

    func fetchUser(for post:Post) -> User {
        guard let user = User.samples.first(where: { $0.id == post.id }) else {
            fatalError("cannot find user")
        }
        return user
    }
}
