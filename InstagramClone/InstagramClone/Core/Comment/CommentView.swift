//
//  CommentView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/13/26.
//

import SwiftUI

struct CommentView: View {
    // MARK: - PROPERTY
    // let user: User
    @State private var comment: String = ""
    @State private var viewModel: CommentViewModel

    // for convenience
    var user: User {
        viewModel.user
    }

    // MARK: - initialize
    init(user: User) {
        _viewModel = State(
            wrappedValue: CommentViewModel(CommentManager(), user:user)
        )
    }

    // MARK: - BODY
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            VStack {
                Header
                //content
                ScrollView {
                    ForEach(Comment.comments) { comment in
                        CommentRow(comment: comment)
                    }
                }

                // intent
                footer
            }
        }
        .environment(viewModel)
    }

    // MARK: - HEADER
    var Header: some View {
        VStack {
            Rectangle()
                .frame(width: 40, height: 2)

            Text("Comments")
                .fontWeight(.semibold)
        }
        .padding(.top)
    }

    // MARK: - FOOTER
    var footer: some View {
        HStack {
            Image(user.photo)
                .resizable()
                .scaledToFill()
                .circle(size: 50)

            TextField(
                "Add a comment for \(user.fullName)",
                text: $viewModel.comment
            )
                .foregroundStyle(.gray)
                .frame(maxWidth: .infinity,alignment: .leading)
                .frame(height: 35)
                .padding(.horizontal)
                .addStroke()

            Image(systemName: "gift")
                .font(.title2)
        }
        .padding(.horizontal)
    }

}

#Preview {
    CommentView(user:.sample)
        .environment(CommentViewModel(CommentManager(), user: .sample))
}

