//
//  Comment.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import Foundation

struct Comment: Identifiable {
    let id: Int
    let caption:String
    var isLike:Bool = false
    var likeCount:Int = 0

    mutating func likeComment() {
        isLike.toggle()
        if isLike {
            likeCount += 1
        } else {
            likeCount -= 1
        }
    }


}

extension Comment {

    static var comments:[Comment] = [
        .init(id: 1, caption: "This is a comment"),
        .init(id: 2, caption: "This is another comment"),
    ]
}
