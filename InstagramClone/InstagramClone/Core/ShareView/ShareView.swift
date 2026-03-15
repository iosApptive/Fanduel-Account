//
//  ShareView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/13/26.
//

import SwiftUI

struct ShareView: View {
    let user:User
    var body: some View {
        Text(user.fullName)
    }
}

#Preview {
    ShareView(user: .sample)
}
