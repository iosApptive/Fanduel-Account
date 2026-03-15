//
//  ContentView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//

import SwiftUI

struct HomeView: View {
    // MARK: - PROPERTY
    @Environment(HomeViewModel.self) var viewModel:HomeViewModel
    @State private var selectionIntent:IntentNavigation? = nil
    // MARK: - BODY
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    HomeHeader()
                    FollowingView()
                    
                    ForEach(viewModel.posts) { post in
                        PostCell(post:post,Intent: $selectionIntent)
                    }
                }
            }
            .sheet(item: $selectionIntent) { intent in
                switch intent {
                case .comment(let user):
                    CommentView(user: user)
                        .presentationDetents([.medium])
                case .repost(let user):
                    RepostView(user: user)
                case .share(let user):
                    ShareView(user: user)
                case .save(let user):
                    BookmarkView(user: user)
                }
            }
        }

    }
}

#Preview {
    HomeView()
        .environment(HomeViewModel(PostManager()))
}

