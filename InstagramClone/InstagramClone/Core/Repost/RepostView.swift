//
//  RepostView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/13/26.
//

import SwiftUI

struct RepostView: View {
    let user: User
    var body: some View {
        Text(user.fullName)
    }
}

#Preview {
    RepostView(user: .sample)
}
