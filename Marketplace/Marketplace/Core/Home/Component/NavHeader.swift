//
//  NavHeader.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//
import SwiftUI

struct NavHeader:View {
    var body: some View {
        HStack {
            Image(systemName: "line.3.horizontal")
            Text("Marketplace")
                .font(.system(size: 26, design: .rounded))
                .fontWeight(.bold)

            HStack(spacing:16) {
                Image(systemName: "bolt.horizontal.circle.fill")
                Image(systemName: "person")
                Image(systemName: "magnifyingglass")
            }
            .font(.title3)
            .frame(maxWidth: .infinity,alignment: .trailing)

        }.padding(.horizontal)
    }
}
