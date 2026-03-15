//
//  Post.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import Foundation

struct Post:Identifiable {
    let id:Int
    let caption:String
    let imageURL:[String]
    let userId:String
    var createdDate:Date = .now
    var isLike = false
    let commentCount:Double = 0.0
    let likesCount:Double = 0.0
    let repostPostCount:Double = 0.0

    


}

extension Post {
    static let post = Post(id:0,caption: "This is a test post", imageURL: ["image4","image","image3"], userId: "1")

    static let posts : [Post] = [
        .init(id:0,caption: "Batman the dark night, no evel can escape my sight.", imageURL: ["image","image3","image2"], userId: "1"),
        .init(id:1,caption: "Superman the man of steal and great power", imageURL: ["image2","image4","image5"], userId: "2"),
        .init(id:2,caption: "My Spider sense is tingling", imageURL: ["image3","image","image4"], userId: "3"),
    ]
}
