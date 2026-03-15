//
//  CommentRow.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/14/26.
//
import SwiftUI

struct CommentRow:View {
    // MARK: - PROPERTY
    @Environment(CommentViewModel.self) var viewModel
    @State var comment:Comment
    // for convenience
    private var user:User {
        viewModel.user
    }
    // MARK: - BODY
    var body: some View {
        HStack(alignment:.top) {
            Image(.image)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())

            VStack(alignment:.leading) {
                Text(user.firstName)
                    .fontWeight(.semibold)
                Text(comment.caption)
            }
            .frame(maxWidth: .infinity,alignment: .leading)

            VStack {
                Image(systemName: showLike())
                    .animate(for: comment.isLike)
                    .foregroundStyle(foregroundLike())
                    .onTapGesture {
                        comment.likeComment()
                    }
                // show only if total comment is greater than 0
                if comment.likeCount > 0 {
                    Text("\(comment.likeCount)")
                }

            }
        }
        .padding()
    }

    private func showLike() -> String {
        comment.isLike == true ? "heart.fill" : "heart"
    }

    private func foregroundLike() -> Color {
        comment.isLike == true ? .red : .black
    }

}
