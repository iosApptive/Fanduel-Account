//
//  BookmarkView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/13/26.
//

import SwiftUI

struct BookmarkView: View {
    let user: User
    var body: some View {
        Text(user.fullName)
    }
}

#Preview {
    BookmarkView(user: .sample)
}
