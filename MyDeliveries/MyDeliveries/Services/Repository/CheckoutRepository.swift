//
//  CheckoutRepository.swift
//  MyDeliveries
//
//  Created by Andres on 06/08/26.
//

import Foundation

protocol CheckoutRepositoryProtocol {
	func createOrder(order: Order) async throws-> Result<Order, Error>
}

class CheckoutRepository: CheckoutRepositoryProtocol {
	// MARK: Variables
	private var firebaseDbUserOrders: FirebaseDBProtocol?
	
	// MARK: Init
	init() {
		self.firebaseDbUserOrders = FirebaseDB(collection: .userOrders)
	}
	
	// MARK: Repository methods
	func createOrder(order: Order) async throws -> Result<Order, Error> {
		do {
			var savedOrder = order
			if let orderId = try await self.firebaseDbUserOrders?.save(data: order.getAsDictionary()) {
				savedOrder.id = orderId
				return .success(savedOrder)
			} else {
				return .failure(NetworkError.genericError)
			}
		} catch {
			return .failure(NetworkError.genericError)
		}
	}
	
	// MARK: Deinit
	deinit {
		self.firebaseDbUserOrders = nil
	}
}
