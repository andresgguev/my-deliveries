//
//  CheckoutViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import SwiftUI

protocol CheckoutViewModelProtocol {
	func createOrder(order: Order) async -> Bool
}

@Observable
class CheckoutViewModel: CheckoutViewModelProtocol {
	// MARK: Variables
	private var repository: CheckoutRepositoryProtocol?
	var products: [Product] = []
	var viewState: ViewState = .fetching
	
	// MARK: Init
	init() {
		self.repository = CheckoutRepository()
	}
	
	// MARK: Utility methods
	func getAddedProducts() -> [Product] {
		products.filter { $0.quantity > 0 }
	}
	
	// MARK: Repository methods
	func createOrder(order: Order) async -> Bool {
		do {
			let result = try await repository?.createOrder(order: order)
			switch result {
				case .success(_):
					viewState = .success
					return true
				case .failure(let error):
					viewState = .error(underlyingError: error)
				case .none:
					viewState = .error(underlyingError: NetworkError.genericError)
			}
			return false
		} catch {
			viewState = .error(underlyingError: NetworkError.genericError)
			return false
		}
	}
	
	// MARK: Deinit
	deinit {
		self.repository = nil
	}
}
