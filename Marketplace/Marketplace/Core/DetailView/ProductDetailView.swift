//
//  ProductDetailView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//

import SwiftUI

struct ProductDetailView: View {
    // MARK: - PROPERTY
    @Binding var item:Product?
    var namespace:Namespace.ID
    // MARK: - BODY
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            if let item {
                VStack {
                    // MARK: - HEADER
                    ProductDetailHeader(item: $item)
                    ScrollView {
                        // MARK: - CONTENT
                        // page table view

                        AsyncImage(
                            url: URL(string: item.thumbnail)
                        ) { content in
                            content
                                .frame(height:300)
                                .clipped()
                        } placeholder: {
                            Rectangle()
                                .frame(height: 300)
                        }



                        VStack(alignment:.leading) {
                            Text(item.title)
                                .font(.title)
                                .fontWeight(.semibold)
                            Text("$\(item.price, specifier: "%.0f")")
                                .font(.headline)
                            Text("Listed 5 days ago . Cambridge, MA")
                                .foregroundStyle(.gray)
                                .padding(.top,5)

                            HStack {
                                Image(systemName: "hand.thumbsup.circle.fill")
                                    .foregroundStyle(.blue)
                                Text("2")
                            }
                            .padding(.top,5)

                            // MARK: - INTENTS
                            HStack {
                                Intent("hand.thumbsup", title: "like")
                                Intent("bookmark", title: "save")
                                Intent("arrowshape.turn.up.right", title: "share")
                            }
                            .padding(.top,16)

                            RoundedRectangle(cornerRadius: 16)
                                .frame(height: 100)

                            // MARK: DESCRIPTION
                            Text("Description")
                                .headLineText()

                            // MARK: - SELLER

                            // reviews about user
                            Button {

                            } label: {
                                Text("See all reviews")
                                    .buttonStyle()
                            }


                            // MARK: - DETAIL
                            Text("Detail")
                                .headLineText()

                            // show more detail
                            Button {

                            } label: {
                                Text("See more")
                                    .buttonStyle()
                            }


                            // MARK: - LOCATION
                            Text("Location")
                                .headLineText()

                            RoundedRectangle(cornerRadius: 16)
                                .frame(height: 80)


                            // MARK: - RELATED PRODUCTS
                            Text("Related sponsored products")
                                .headLineText()

                        }
                        .align(.leading)
                        .padding(.horizontal)
                    }
                }
            }
        }
    }


    func Intent(_ icon:String,title:String) -> some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
            Text(title.capitalized)
        }
        .frame(maxWidth: .infinity,alignment: .center)
        .background(.red)
    }
}

#Preview {
    @Previewable @Namespace var namepace
    ProductDetailView(
        item:.constant(HomeViewModel(ProductManager()).products[0]),
        namespace: namepace
    )
}

struct ProductDetailHeader:View {
    @Binding var item:Product?
    var body: some View {
        HStack {
            Image(systemName: "xmark")
                .onTapGesture {
                    item = nil
                }
            Spacer()
            HStack(spacing:20) {
                Image(systemName: "magnifyingglass")
                Image(systemName: "ellipsis")
            }
        }
        .font(.title2)
        .padding([.horizontal, .bottom])
    }
}


extension View {
    func align(_ alignment: Alignment) -> some View {
        self.frame(maxWidth: .infinity,alignment: alignment)
    }

    func buttonStyle() -> some View {
        self.frame(maxWidth: .infinity)
            .frame(height:40)
            .fontWeight(.semibold)
            .foregroundStyle(.black)
            .background(Color(.systemGray5),in: .rect(cornerRadius: 12))
    }

    func headLineText() -> some View {
        self.font(.title3)
        .fontWeight(.semibold)
        .align(.leading)
        .padding(.top,8)
    }
}
