//
//  ProductListingViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import Foundation

@Observable
class ProductListingViewModel {
	var products: [Product] = []
	var viewState: ViewState = .fetching
	
	private var productServiceManager: ProductServiceManager?
	
	init() {
		self.productServiceManager = ProductServiceManager()
	}
	
	func getProducts() async throws {
		viewState = .fetching
		do {
			let products = try await productServiceManager?.getProducts()
			self.products = products ?? []
			viewState = .success
		} catch {
			viewState = .error(underlyingError: NetworkError.genericError)
			throw error
		}
	}
	
	deinit {
		productServiceManager = nil
	}
}
