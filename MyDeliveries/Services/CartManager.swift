//
//  CartManager.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import Foundation
import SwiftData

@Observable
final class CartManager {
	private var context: ModelContext
	
	init(context: ModelContext) {
		self.context = context
	}
	
	func addProduct(product: Product) -> CartProduct {
		// Si el producto ya existe en el carrito, solo aumenta la cantidad
		var cartProduct: CartProduct
		let descriptor = FetchDescriptor<CartProduct>(
			predicate: #Predicate { $0.id == product.id }
		)
		
		if let existing = try? context.fetch(descriptor).first {
			existing.quantity += 1
			cartProduct = existing
		} else {
			let newProduct = CartProduct(id: product.id, name: product.name, price: product.price)
			context.insert(newProduct)
			cartProduct = newProduct
		}
		
		save()
		return cartProduct
	}
	
	func updateQuantity(_ product: CartProduct, quantity: Int) {
		if quantity <= 0 {
			remove(product)
		} else {
			product.quantity = quantity
			save()
		}
	}
	
	func remove(_ product: CartProduct) {
		context.delete(product)
		save()
	}
	
	func clearCart() {
		let descriptor = FetchDescriptor<CartProduct>()
		if let allProducts = try? context.fetch(descriptor) {
			allProducts.forEach { context.delete($0) }
			save()
		}
	}
	
	private func save() {
		do {
			try context.save()
		} catch {
			print("Error saving cart: \(error)")
		}
	}
}
