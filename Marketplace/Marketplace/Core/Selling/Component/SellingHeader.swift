//
//  SellingHeader.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import SwiftUI

struct SellingHeader:View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        HStack {
            HStack {
                Image(systemName: "chevron.left")
                    .onTapGesture {
                        dismiss()
                    }
            }
            .frame(width: 80,alignment: .leading)
            Text("Selling")
                .fontWeight(.semibold)
                .align(.center)
            HStack(spacing:16){
                Image(systemName: "plus")
                Image(systemName: "gearshape")
            }
            .frame(width: 80,alignment: .trailing)

        }
        .font(.title2)
        .padding(.horizontal)
    }
}
