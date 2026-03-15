//
//  NotificationButton.swift
//  InstagramClone
//
//  Created by Guyvenson Cadet on 2/11/26.
//
import SwiftUI

struct NotificationButton:View {
    var body: some View {
        Image(systemName: "heart")
            .font(.title)
            .foregroundColor(.gray)
            .overlay(alignment: .topTrailing) {
                Circle()
                    .fill(.red)
                    .frame(width: 15, height: 15)
                    .background(
                        Circle()
                            .stroke(.white,lineWidth: 8)
                    )
                    .offset(x: 0, y: 0)
            }
    }
}
