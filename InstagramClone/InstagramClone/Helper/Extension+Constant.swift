//
//  Extension+Constant.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import SwiftUI


extension View {
    func circle(size:CGFloat) -> some View {
        self.frame(width: size,height:size)
            .clipShape(Circle())
    }

    func addStroke() -> some View {
        self.background(
            RoundedRectangle(cornerRadius: 10)
                .stroke(.gray,lineWidth: 0.15)

        )
    }

    func animate(for value:Bool) -> some View {
        self.animation(.easeInOut(duration: 0.12),value: value)
    }

    func textFieldStyle() -> some View {
        self.frame(maxWidth: .infinity)
            .frame(minHeight: 50)
            .padding(.horizontal)
            .background(.gray.opacity(0.10),in:.rect(cornerRadius: 10))
            .padding(.horizontal)
            .padding(.bottom,10)
    }

    func buttonStyle() -> some View {
        self.frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .frame(minHeight: 50)
            .padding(.horizontal)
            .background(.instagramBlue,in:.rect(cornerRadius: 10))
            .padding(.horizontal)
            .padding(.bottom,10)
    }
}
