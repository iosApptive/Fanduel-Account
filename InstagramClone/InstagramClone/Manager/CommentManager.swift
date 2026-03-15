//
//  CommentManager.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/14/26.
//

import Foundation

class CommentManager {

    // MARK: - PROPERTY
    var comments: [Comment] = []

    init() {
        fetchComments()
    }

    // MARK: - CREATE
    func addComment(_ comment: Comment) {
        comments.append(comment)
    }

    // MARK: - READ
    private func fetchComments()  {

    }

    // MARK: - UPDATE
    func likeComment(at index: Int) {
        comments[index].isLike.toggle()
    }

    // MARK: - DELETE



}
