//
//  ProductServiceManager.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import Foundation

protocol ProductServiceManagerProtocol {
	func getProducts() async throws -> [Product]
	func updateProduct(product: Product) async throws -> Bool
}

class ProductServiceManager: ProductServiceManagerProtocol {
	private var firebaseDB: FirebaseDB?
	
	init() {
		self.firebaseDB = FirebaseDB(collection: .product)
	}
	
	func getProducts() async throws -> [Product] {
		do {
			let products = try await self.firebaseDB?.get(type: Product.self, queryOptions: nil)
			return products ?? []
		} catch {
			throw error
		}
	}
	
	func updateProduct(product: Product) async throws -> Bool {
		do {
			let productData: [String: Any] = product.getAsDictionary()
			try await self.firebaseDB?.save(data: productData)
		}
		return true
	}
	
	func insertProducts(product: [String: Any]) async throws -> Bool {
		do {
			try await self.firebaseDB?.save(data: product)
		}
		return true
	}
	
	deinit {
		self.firebaseDB = nil
	}
}
