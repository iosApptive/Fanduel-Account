//
//  ProductRow.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//
import SwiftUI

struct ProductRow:View {
    let item:Product
    var namespace:Namespace.ID
    var body: some View {
        VStack(alignment:.leading) {


            AsyncImage(url: URL(string: item.thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(height: 240)
                    .animation(.bouncy(duration: 0.14), value: item.id)
                    .matchedGeometryEffect(id: item.id, in: namespace)
                    .clipped()
            } placeholder: {
                Rectangle()
                    .frame(height: 240)
            }


            Text(item.title)
                .font(.title3)
                .fontWeight(.semibold)
                .frame(height: 30)
                .lineLimit(1)
                .padding(.leading)

        }
    }
}
