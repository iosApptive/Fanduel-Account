//
//  FollowingView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//
import SwiftUI


struct FollowingView:View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing:30) {
                ForEach(User.samples) { item in
                    ImageView(item:item) {
                        Text(item.firstName)
                    }
                }
            }
            .padding(.horizontal)
        }

    }
}

