//
//  HomeHeader.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//
import SwiftUI


struct HomeHeader:View {
    var body: some View {
        HStack {
            Image(systemName: "plus")
                .font(.title)
            HStack {
                Text("instagram")
                    .font(.title)
                    .fontWeight(.bold)
                Image(systemName: "chevron.down")
                    .font(.footnote)
            }
            .frame(maxWidth: .infinity)
            NotificationButton()
        }
        .padding(.horizontal)
    }
}
