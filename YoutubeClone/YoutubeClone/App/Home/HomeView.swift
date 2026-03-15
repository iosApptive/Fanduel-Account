//
//  HomeView.swift
//  YoutubeClone
//
//  Created by Guyvenson Cadet on 3/14/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                HomeHeaderView()
            }
        }
    }
}

#Preview {
    HomeView()
}

struct HomeHeaderView:View {
    var body: some View {
        HStack {
            HStack {
                Image(systemName: "play")
                Text("YouTube")
                    .fontWeight(.bold)
            }
            .frame(maxWidth: .infinity,alignment: .leading)

            HStack(spacing:20) {
                Image(systemName: "wifi")
                Image(systemName: "bell")
                Image(systemName: "magnifyingglass")
            }
        }
        .font(.title2)
        .padding(.horizontal)
    }
}
