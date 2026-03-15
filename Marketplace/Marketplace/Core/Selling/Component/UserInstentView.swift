//
//  UserInstentView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import SwiftUI


struct UserInstentView:View {
    var body: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack {
                ForEach(UserIntent.allCases) { item in
                    Text(item.title.capitalized)
                        .frame(height:35)
                        .padding(.horizontal)
                        .background(Color(.systemGray4),in:.capsule)
                }
            }
            .padding(.horizontal)
        }
    }
}
