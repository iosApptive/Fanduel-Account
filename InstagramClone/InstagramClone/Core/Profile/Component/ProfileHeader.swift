//
//  ProfileHeader.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//
import SwiftUI

struct ProfileHeader:View {
    let user:User
    @Environment(\.dismiss) var dismiss

    var body: some View {
        HStack {
            Image(systemName: "chevron.left")
                .font(.title2)
                .padding(.trailing,5)
                .onTapGesture {
                    dismiss()
                }
            Text(user.firstName)
                .font(.title2)
                .fontWeight(.semibold)
            // check mark
            Image(systemName: "")
            Spacer()
            HStack(spacing:20) {
                Image(systemName: "bell")
                    .font(.title2)
                Image(systemName: "ellipsis")
            }
        }
        .padding(.horizontal)
    }
}
