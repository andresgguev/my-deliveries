//
//  CartProduct.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import Foundation
import SwiftData

@Model
final class CartProduct {
	@Attribute(.unique) var id: String
	var name: String
	var price: Double
	var quantity: Int
	var imageURL: String?
	var dateAdded: Date
	
	init(
		id: String = UUID().uuidString,
		name: String,
		price: Double,
		quantity: Int = 1,
		imageURL: String? = nil,
		dateAdded: Date = .now
	) {
		self.id = id
		self.name = name
		self.price = price
		self.quantity = quantity
		self.imageURL = imageURL
		self.dateAdded = dateAdded
	}
	
	var subtotal: Double {
		price * Double(quantity)
	}
}
