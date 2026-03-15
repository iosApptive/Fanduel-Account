//
//  ListingDetailViewModel.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//

import Foundation
import Observation
import PhotosUI
import SwiftUI

@Observable
@MainActor
final class ListingDetailViewModel {

    // MARK: - PROPERTY
    var title:String = ""
    var price:String = ""
    var description:String = ""
    var condition:Condition? = nil
    var selectedImages:[UIImage] = []
    private let manager:ListingManager

    var imageSelection:PhotosPickerItem? = nil
    var showError:Bool = false
    var listingError:ListingError? = nil {
        didSet {
            showError.toggle()
        }
    }

    // MARK: - INITIALIZED
    init(_ manager:ListingManager) {
        self.manager = manager
    }

    private func setImage(from selection:PhotosPickerItem?) {
        guard let selection else {
            return
        }

        Task {
            if let data = try await selection.loadTransferable(type:Data.self) {
                if let image = UIImage(data: data) {
                    selectedImages.append(image)
                }
            }
        }

    }

    // MARK: - CREATE
    func createListing(completion:@escaping (Bool)->Void) async throws {
        // show error for condition is not set
        guard !selectedImages.isEmpty else {
            listingError = .noImage
            return
        }
        
        // show error for title is not set
        guard !title.isEmpty else {
            listingError = .noTitle
            return
        }

        // show error for price is not set
        guard !price.isEmpty else {
            listingError = .noPrice
            return
        }

        // show error for condition is not set
        guard condition != nil else {
            listingError = .noCondition
            return
        }

        // cast thumbnail from uiimage to string
        let thumbnailData = selectedImages[0].jpegData(compressionQuality: 1.0)
        guard let thumbnail = thumbnailData?.base64EncodedString(
            options: .lineLength64Characters
        ) else {
            return
        }

        // cast all image from uiimage to string
        var imageString:[String] = []
        for image in selectedImages {
            if let data = image.jpegData(compressionQuality: 0.8) {
             let base64String = data.base64EncodedString(options: .lineLength64Characters)
                imageString.append(base64String)
            }
        }


        // construct product
        let product = Product(
            title: title,
            price: Double(price)!,
            thumbnail: thumbnail,
            description: description, category: .clothing,
            condition: condition!,
            images: imageString
        )

        // upload product
        try await manager.creatListing(product) { success in
            completion(success)
        }


    }


}


enum ListingError:Error, LocalizedError, Identifiable {
    var id:UUID { UUID() }

    case noTitle
    case noPrice
    case noCondition
    case noImage

    var errorDescription: String? {
        switch self {
        case .noTitle:
            return "Title must not be empty, please try again"
        case .noPrice:
            return "Price must not be empty please enter price"
        case .noCondition:
            return "Condition must be selected, please select a condition"
        case .noImage:
            return "One or more images is required, please select image now."
        }
    }


}
