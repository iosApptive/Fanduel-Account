//
//  ListingDetailHeader.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/18/26.
//
import SwiftUI


struct ListingDetailHeader:View {
    // MARK: - PROPERTY
    @Environment(\.dismiss) var dismiss
    @Environment(ListingDetailViewModel.self) var viewModel

    // MARK: - BODY
    var body: some View {
        HStack {
            Image(systemName: "xmark")
                .font(.title3)
                .frame(width: 80,alignment: .leading)
                .onTapGesture {
                    dismiss()
                }
            Text("Listin detail")
                .font(.headline)
                .frame(maxWidth: .infinity)
            // MARK: - POST LISTING
            Button {
                Task {
                    try await viewModel.createListing { success in
                        if success {
                            dismiss()
                        }
                    }
                }
            } label: {
                Text("Publish")
                    .foregroundStyle(.blue)
                    .frame(width: 80,alignment: .trailing)
            }


        }
        .padding(.horizontal)
    }
}
