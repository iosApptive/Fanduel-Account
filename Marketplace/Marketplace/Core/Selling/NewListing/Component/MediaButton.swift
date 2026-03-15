//
//  MediaButton.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/18/26.
//
import SwiftUI


struct MediaButton:View {
    let title:String
    let icon:String

    var body: some View {

            VStack(spacing:12) {
                Image(systemName: icon)
                    .font(.title2)
                Text(title)
            }
            .foregroundStyle(.black)
            .frame(width: UIScreen.main.bounds.size.width/2 - 20)
            .frame(height: 150)
            .addStroke()

    }
}

