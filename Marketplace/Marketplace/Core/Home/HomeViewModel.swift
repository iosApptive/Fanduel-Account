//
//  HomeViewModel.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/21/26.
//

import Foundation
import Observation

@Observable
class HomeViewModel {

    let manager: ProductManager
    var products: [Product] {
        manager.products
    }

    init(_ manager: ProductManager) {
        self.manager = manager
    }
}
