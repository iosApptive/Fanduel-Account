//
//  ContentView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - PROPERTY
    let columns = Array(
        repeating: GridItem(.flexible(minimum: 100),spacing: 5),
        count: 2
    )
    @State private var selectionCategory:ProductCategory = .forYou
    @State private var selectedProduct:Product? = nil
    @Namespace var namespace

    @State private var viewModel = HomeViewModel(ProductManager())


    // MARK: - BODY
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    
                    NavHeader()
                    
                    ProductCategoryView(selection: $selectionCategory)
                    
                    HStack{
                        Text(selectionCategory.subtitle)
                            .font(.headline)
                            .fontWeight(.bold)
                        
                        HStack{
                            Image(systemName: "pin")
                            Text("Cambridge")
                                .foregroundStyle(.blue)
                        }
                        .frame(maxWidth: .infinity,alignment: .trailing)
                    }
                    .padding(.horizontal)
                    
                    ScrollView {
                        LazyVGrid(columns:columns) {
                            ForEach(viewModel.products) { item in
                                ProductRow(item: item,namespace: namespace)
                                    .onTapGesture {
                                        withAnimation(.bouncy) {
                                            selectedProduct = item
                                        }
                                    }
                            }
                        }
                    }
                }
                
                if let _ = selectedProduct {
                    ProductDetailView(item: $selectedProduct,namespace: namespace)
                }
            }
        }
    }
}


#Preview {
    ContentView()
}

