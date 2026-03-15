//
//  ProductCategoryView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//
import SwiftUI

struct ProductCategoryView:View {
    @Binding var selection:ProductCategory
    var body: some View {
        ScrollView(.horizontal) {
            HStack {
                NavigationLink {
                    SellingView()
                } label: {
                    Text("Sell")
                        .foregroundStyle(.black)
                        .padding(.trailing)
                }

                ForEach(ProductCategory.allCases) { item in
                    Text(item.title.capitalized)
                        .foregroundStyle(foreground(item))
                        .frame(height: 30)
                        .padding(.horizontal)
                        .background(background(item),in:.capsule)
                        .onTapGesture {
                            selection = item
                        }
                }
            }
            .padding(.leading)
        }
    }

    func foreground(_ item:ProductCategory) -> Color {
        selection == item ? .blue : .black
    }

    func background(_ item:ProductCategory) -> Color {
        selection == item ? .blue.opacity(0.12) : .clear
    }

}


enum ProductCategory:String,CaseIterable,Identifiable{
    case forYou,local,jobs,more
    var id:String{self.rawValue}

    var title:String {
        switch self {
        case .forYou:
            return "For you"
        case .local, .jobs, .more:
            return rawValue.capitalized
        }
    }


    var subtitle:String {
        switch self {
        case .forYou:
            return "Today's picks"
        case .local:
            return "Suggested for you"
        case .jobs:
            return "Jobs near you"
        case .more:
            return ""
        }
    }
}
