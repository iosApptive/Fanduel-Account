//
//  ListingManager.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//

import Foundation
import FirebaseFirestore

class ListingManager {

    var products: [Product] = []

    private let DbRef = Firestore.firestore().collection("product")

    private func productDocument(id:String) -> DocumentReference {
        DbRef.document(id)
    }

    // post lising on marketplace
    func creatListing(_ product: Product,completion:@escaping(Bool) -> ()) async throws {
        do {
            try productDocument(id:product.id!).setData(from: product)
            completion(true)
        } catch {
            completion(false)
            print("DEBUG: \(error.localizedDescription)")
        }
    }

    
}
