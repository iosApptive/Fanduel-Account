//
//  CreateListingButton.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import SwiftUI

struct CreateListingButton:View {
    @Binding var presented:Bool
    var body: some View {
        HStack {
            Circle()
                .frame(width: 45, height: 45)

            Button {
                presented.toggle()
            } label: {
                HStack {
                    Image(systemName: "plus")
                    Text("Create listing")
                }
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .frame(height:45)
                .frame(maxWidth: .infinity)
                .background(.blue,in:.rect(cornerRadius: 8))
            }
        }
        .padding([.horizontal, .top])
    }
}
