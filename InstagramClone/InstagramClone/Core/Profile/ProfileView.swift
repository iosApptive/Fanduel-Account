//
//  ProfileView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import SwiftUI

struct ProfileView: View {
    // MARK: - PROPERTY
    var user:User
    @State private var selection:Category = .posts
    let columns = [
        GridItem(.flexible(minimum: 100),spacing: 1),
        GridItem(.flexible(minimum: 100),spacing: 1),
        GridItem(.flexible(minimum: 100),spacing: 1)
    ]

    
    // MARK: - BODY
    var body: some View {
        VStack {
            ProfileHeader(user: user)
            ScrollView {
                HStack(spacing:16) {
                    ImageView(item: user) {

                    }

                    VStack(alignment:.leading,spacing: 12) {
                        Text(user.fullName)
                            .font(.system(size: 18))
                            .fontWeight(.semibold)
                        HStack(spacing:30) {
                            StatView("posts", value: 23)
                            StatView("followers", value: 432)
                            StatView("following", value: 521)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)


                // MARK: - BIO
                VStack(alignment:.leading) {
                    if let bio = user.bio {
                        Text(bio)
                    }

                    HStack {
                        Text("Follow")
                            .buttonStyle(fg: .white, bg: .instagramBlue)
                        Text("Message")
                            .buttonStyle(fg: .black, bg: .instagramLighGray)
                    }


                }
                .padding()

                CategoryView(selection: $selection)
                    .padding(.horizontal)

                LazyVGrid(columns: columns,spacing: 1) {
                    ForEach(0..<12) { _ in
                        Rectangle()
                            .frame(height: 140)
                    }
                }

            }
        }
        .navigationBarHidden(true)
    }

    func StatView(_ title:String, value:Double) -> some View {
        VStack(alignment:.leading) {
            Text("\(value, specifier: "%.0f")")
                .font(.system(size: 18))
                .fontWeight(.semibold)
            Text(title)
                .fontWeight(.light)
                .font(.system(size: 15))
        }
    }
}

#Preview {
    ProfileView(user: User.sample)
}

struct CategoryView:View {
    @Binding var selection:Category
    @Namespace var namespace
    var body: some View {
        HStack {
            ForEach(Category.allCases) { item in
                VStack(spacing:8) {
                    Image(systemName: item.icon)
                        .font(.system(size: 25))
                        .symbolVariant(showSymbol(for: item))
                        .foregroundColor(showSelection(for: item))
                        .background(.white)
                        .onTapGesture {
                            withAnimation(.snappy) {
                                selection = item
                            }
                        }

                    if item == selection {
                        Rectangle()
                            .frame(height: 2)
                            .padding(.horizontal,16)
                            .matchedTransitionSource(id:"slide", in: namespace)
                    } else {
                        Rectangle()
                            .fill(.clear)
                            .frame(height: 2)
                            .padding(.horizontal,16)
                    }

                }
                .frame(maxWidth: .infinity)
            }
        }
    }

    func showSelection(for category:Category) -> Color {
        selection == category ? .black : .gray
    }

    func showSymbol(for category:Category) -> SymbolVariants {
        selection == category ? .fill : .none
    }
}

enum Category:Identifiable, CaseIterable {
    case posts, video, saved

    var id:UUID {
        UUID()
    }

    var icon:String {
        switch self {
        case .posts:
            return "square.grid.3x3"
        case .video:
            return "play.square"
        case .saved:
            return "person.crop.square"
        }
    }
}



extension View {
    func buttonStyle(fg:Color,bg:Color) -> some View {
        self.frame(maxWidth: .infinity)
            .frame(height: 33)
            .foregroundStyle(fg)
            .background(bg,in: .rect(cornerRadius: 8))
    }
}
