//
//  MarketplaceTextField.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/17/26.
//

import Foundation
import SwiftUI

struct MarketplaceTextField: ViewModifier {

    var text: String
    let prompt:String
    @FocusState var isFocused

    func body(content: Content) -> some View {
        ZStack(alignment: .topLeading) {
            content
                .focused($isFocused)
                .offset(y: isFocused ? 8 : 4)

            Text(prompt)
                .frame(maxWidth: .infinity,alignment: .leading)
                .animation(.smooth(duration:0.4), value: isFocused)
                .foregroundStyle(.gray)
                .offset(y:offset())
                .scaleEffect(scaleEffect(),anchor: .leading)


        }
        .frame(maxWidth: .infinity)
        .frame(height: 60)
        .padding(.horizontal)
        .addStroke(color: isFocused ? .blue : .gray)
        .padding(.horizontal)
        .padding(.top,8)
    }

    func offset() -> CGFloat {
        isFocused || !text.isEmpty ? -18 : 0
    }

    func scaleEffect() -> CGFloat {
        isFocused || !text.isEmpty ? 0.90 : 1
    }

}


extension View {
    func marketplaceField(_ text: String,prompt:String) -> some View {
        modifier(MarketplaceTextField(text:text, prompt: prompt))
    }
}
