//
//  PostCell.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//
import SwiftUI

enum IntentNavigation:Hashable, Identifiable {
    case comment(User)
    case repost(User)
    case share(User)
    case save(User)

    var id:UUID {
        UUID()
    }
}


struct PostCell:View {
    // MARK: - PROPERTY

    @Environment(HomeViewModel.self) var viewModel
    @State var currentPage:Int = 0
    @State var post:Post
    @Binding var Intent:IntentNavigation?
    var user:User {
        viewModel.fetchUser(for: post)
    }

    // MARK: - BODY
    var body: some View {
        VStack(alignment:.leading) {
            // MARK: - USER
            HStack {
                NavigationLink {
                    ProfileView(user: user)
                } label: {
                    HStack {
                        Image(user.photo)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 40)
                            .clipShape(Circle())

                        VStack(alignment:.leading) {
                            Text(user.firstName.capitalized)
                                .foregroundStyle(.black)
                                .font(.headline)
                            Text("Cambridge, MA")
                                .font(.footnote)
                                .foregroundStyle(.gray)
                        }
                        .frame(maxWidth: .infinity,alignment: .leading)
                    }
                }


                // MARK: - ABOUT POST
                Image(systemName: "ellipsis")
                    .frame(width: 50, height: 40,alignment: .trailing)
                    .background(.white)
                    .onTapGesture {
                        // show post info action
                    }
            }
            .padding([.horizontal,.top])

            // MARK: - CONTENT
            VStack(alignment:.center) {
                PageView($currentPage, pageCount: post.imageURL.count) {

                    // media type // maybe images or videos
                    ForEach(0..<post.imageURL.count, id: \.self) { index in
                        Image(post.imageURL[index])
                            .resizable()
                            .frame(height: 450)
                            .clipped()
                            .onTapGesture(count: 2) {
                                post.isLike.toggle()
                            }
                    }
                }
            }

            // MARK: - INTENTS
            HStack(spacing:25) {
                UserIntent(showlike())
                    .animate(for: post.isLike)
                    .foregroundStyle(foregroundForLikes())
                    .onTapGesture {
                        post.isLike.toggle()
                    }

                UserIntent("chat", value: post.commentCount)
                    .onTapGesture {
                        Intent = .comment(user)
                    }
                UserIntent("repost", value: post.repostPostCount)
                    .onTapGesture {
                        Intent = .repost(user)
                    }
                UserIntent("send")
                    .onTapGesture {
                        Intent = .share(user)
                    }

                Spacer()

                UserIntent("bookmark")
                    .onTapGesture {
                        Intent = .save(user)
                    }
            }
            .padding(.horizontal)
            .padding(.top,5)

            // MARK: - CAPTION

            Text(
                post.caption
            )
            .padding(.horizontal)
            .padding(.top,5)

        }
    }


    private func UserIntent(_ icon:String, value:Double? = nil) -> some View {
        HStack(spacing:10) {
            Image(icon)
                .resizable()
                .font(.title2)
                .frame(width: 25,height: 25)
                .background(.white)
            if let value, value > 0 {
                Text("\(value, specifier: "%.0f")")
                    .fontWeight(.semibold)
            }
        }
    }

    func foregroundForLikes() -> Color {
        post.isLike ? .red : .black
    }

    func showlike() -> String {
        post.isLike ? "isLike" : "like"
    }

}
