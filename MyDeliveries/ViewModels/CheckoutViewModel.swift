//
//  CheckoutViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import SwiftUI

protocol CheckoutViewModelProtocol {
	
}

@Observable
class CheckoutViewModel: CheckoutViewModelProtocol {
	var products: [Product] = []
	
	func getAddedProducts() -> [Product] {
		products.filter { $0.quantity > 0 }
	}
}
