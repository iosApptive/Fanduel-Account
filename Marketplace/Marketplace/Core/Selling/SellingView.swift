//
//  SellingView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//

import SwiftUI

struct SellingView: View {
    @State private var isPresented: Bool = false
    var body: some View {
        VStack {
            SellingHeader()
            ScrollView {
                UserInstentView()

                CreateListingButton(presented:$isPresented)
            }
            .sheet(isPresented: $isPresented) {
                CreateNewListingView()
                    .presentationDetents([.medium])
            }
        }
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

#Preview {
    SellingView()
}

struct CreateNewListingView:View {
    // MARK: - PROPERTY
    @State private var isPresented: Bool = false
    // MARK: - BODY
    var body: some View {
        VStack(alignment:.leading) {
                RoundedRectangle(cornerRadius: .infinity)
                    .frame(width:50,height: 4)
                    .align(.center)


            Text("Create new listing")
                .font(.title3)
                .fontWeight(.semibold)
                .align(.leading)
                .padding([.horizontal, .top])

            ListingType("bag", title: "One item")
                .onTapGesture {
                    isPresented.toggle()
                }

            ListingType("car", title: "Multiple items",subtitle: "for local pickup or drop off only")

            ListingType("tag", title: "Vehicle")

            ListingType("house", title: "Home for sale or rent")

            ListingType("tag", title: "Sale event",subtitle: "Such as a garage sale estate sale, or swap")

            ListingType("bag", title: "Job")

        }
        .align(.leading)
        .fullScreenCover(isPresented: $isPresented) {
            ListingDetailView()
        }
    }

    func ListingType(_ icon:String, title:String, subtitle:String? = nil) -> some View {
        HStack {
            Image(systemName: "\(icon).fill")
                .font(.title2)
                .frame(width: 50, height: 50)
                .background(Color(.systemGray5),in:.circle)
            VStack(alignment:.leading) {
                Text(title)
                    .font(.title3)
                    .fontWeight(.semibold)
                if let subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top,5)
    }
}

