//
//  ImageView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//
import SwiftUI


struct ImageView<Content:View>:View {
    let item:User
    let content:Content?
    let size:CGFloat = 90

    init(item: User, @ViewBuilder content: () -> Content) {
        self.item = item
        self.content = content()
    }

    var body: some View {
        VStack {
            Image(item.photo)
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(gradient(),lineWidth: 4)
                        .frame(width: size + 10, height:size + 10)
                }
                .padding(.vertical, 10)

            if let content = content {
                content
            }
        }
    }

    private func gradient() -> LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [.purple,.red, .yellow]),
            startPoint: .topTrailing,
            endPoint: .bottomLeading
        )
    }
}
