//
//  ListingDetailView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import SwiftUI
import PhotosUI

struct ListingDetailView:View {
    @State private var viewModel = ListingDetailViewModel(ListingManager())
    @State private var photosPickerItems:[PhotosPickerItem] = []
    @Environment(\.dismiss) var dismiss

    var body: some View {
        @Bindable var viewModel = viewModel
        VStack {
            // MARK: - HEADER
            ListingDetailHeader()
                .environment(viewModel)
            ScrollView {

                // MARK: - MEDIA
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        if !viewModel.selectedImages.isEmpty {
                            ForEach(
                                0..<viewModel.selectedImages.count,
                                id:\.self
                            ) { index in
                                Image(uiImage: viewModel.selectedImages[index])
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 80, height: 150)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .clipped()
                                    .onTapGesture {
                                        // allow for selecting thumbnail image
                                    }
                            }
                        }

                        MediaButton(title: "Create a video\n(1 minute max)", icon:"plus.square.dashed")

                        PhotosPicker(
                            selection: $photosPickerItems,
                            maxSelectionCount: 5,matching: .images
                        ) {
                            MediaButton(title: "Add photos / video", icon:"plus.rectangle.on.rectangle")
                        }



                    }
                    .padding(.horizontal)

                }


                // MARK: - INPUTS
                TextField("", text: $viewModel.title)
                    .marketplaceField(viewModel.title,prompt:"Title")

                TextField("", text: $viewModel.price)
                    .keyboardType(.numberPad)
                    .marketplaceField(viewModel.price,prompt:"Price")

                Text("Condition")
                    .headLineText()
                    .padding(.horizontal)

                ConditionView(selection: $viewModel.condition)


                TextField("", text: $viewModel.description)
                    .marketplaceField(
                        viewModel.description,
                        prompt:"Description (recommented)"
                    )


                // MARK: - CREATE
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
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height:44)
                        .background(.blue,in: .rect(cornerRadius: 8))
                        .padding(.horizontal)
                }
                .alert(
                    "Invalid Form",
                    isPresented: $viewModel.showError) {
                        // nothing here..
                    } message: {
                        Text(viewModel.listingError?.errorDescription ?? "")
                    }





            }
            .onChange(of: photosPickerItems) {_,_ in
                Task {
                    for items in photosPickerItems {
                        if let data = try? await items.loadTransferable(
                            type: Data.self) {
                            if let image = UIImage(data: data) {
                                viewModel.selectedImages.append(image)
                            }
                        }
                    }
                }
            }

        }
    }
}

#Preview {
    ListingDetailView()
}







extension View {
    func TextFieldStyle() -> some View {
        self.frame(height: 55)
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            .addStroke()
            .padding(.horizontal)
            .padding(.vertical,8)
    }

    func addStroke(color:Color = .gray) -> some View {
        self.frame(maxWidth: .infinity)
            .background(
            RoundedRectangle(cornerRadius: 12)
                .stroke(color,lineWidth: 0.25)
        )
    }

    func makeBubble(fg:Color,bg:Color) -> some View {
        self.foregroundStyle(fg)
            .frame(height: 44)
            .padding(.horizontal)
            .background(bg,
                in:.rect(cornerRadius: 8)
            )
    }
}

