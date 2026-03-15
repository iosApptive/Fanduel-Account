//
//  UserIntent.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import Foundation

enum UserIntent: String, Identifiable, CaseIterable {
    case shippingOrders
    case inbox
    case yourListings
    case yourJobs
    case announcements
    case insights
    case notification

    var id: String { self.rawValue }

    var title:String {
        switch self {
        case .shippingOrders:
            return "Shipping Orders"
        case .yourJobs:
            return "Your Jobs"
        case .yourListings:
            return "Your Listings"
        default:
            return rawValue
        }
    }
}
