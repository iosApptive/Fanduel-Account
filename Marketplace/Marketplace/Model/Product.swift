//
//  Product.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/15/26.
//

import Foundation
import UIKit
import FirebaseFirestore

struct Product: Codable,Identifiable {
    @DocumentID var id: String?
    let title: String
    let price: Double
    let thumbnail: String
    var description: String?
    let category: Category
    let condition: Condition
    let images: [String]




}

enum Category: String, Codable {
    case electronics
    case clothing
    case homeAndGarden
    case books
    case games
    case auto
    case rentals
    case furniture
}

