//
//  PageView.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/12/26.
//

import SwiftUI

struct PageView<Content: View>: View {
    @Binding var currentPage: Int
    var pageCount: Int
    let content:Content

    init(
        _ currentPage: Binding<Int>,
        pageCount: Int,
        @ViewBuilder content: () -> Content
    ) {
        self._currentPage = currentPage
        self.pageCount = pageCount
        self.content = content()
    }

    var body: some View {
        TabView(selection: $currentPage) {
            content
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .frame(height: 450)

        if pageCount > 0 {
            PageIndicator(currentPage, pageCount: pageCount)
        }
    }
}

#Preview {
    PageView(.constant(0),pageCount: 2) {}
}

struct PageIndicator:View {
    var currentPage:Int
    let pageCount:Int

    init(_ currentPage: Int, pageCount: Int) {
        self.currentPage = currentPage
        self.pageCount = pageCount
    }

    var body: some View {
        HStack {
            ForEach(0..<pageCount,id:\.self) { index in
                Circle()
                    .fill(isSelected(index))
                    .frame(width: isSelectedSize(index), height: isSelectedSize(index))
                    .animation(.smooth, value: currentPage)
            }
        }
    }

    func isSelected(_ index:Int) -> Color {
        index == currentPage ? .instagramPurpel : .gray.opacity(0.4)
    }

    func isSelectedSize(_ index:Int) -> CGFloat {
        index == currentPage ? 8 : 5
    }
}
