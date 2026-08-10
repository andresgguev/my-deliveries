//
//  Order.swift
//  MyDeliveries
//
//  Created by Andres on 05/08/26.
//

import Foundation

nonisolated struct Order: Codable, Identifiable {
	var id: String
	var orderNumber: String
	var orderStatus: OrderStatus
	var totalPrice: Double
	var products: [Product]
	var storeLocation: Geolocation
	var destinationLocation: Geolocation
	
	nonisolated enum CodingKeys: String, CodingKey {
		case id
		case orderNumber = "order_number"
		case orderStatus = "order_status"
		case totalPrice = "total_price"
		case products
		case storeLocation = "store_location"
		case destinationLocation = "destination_location"
	}
	
	mutating func decode(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		self.id = try container.decode(String.self, forKey: .id)
		self.orderNumber = try container.decode(String.self, forKey: .orderNumber)
		self.orderStatus = try container.decode(OrderStatus.self, forKey: .orderStatus)
		self.totalPrice = try container.decode(Double.self, forKey: .totalPrice)
		self.products = try container.decode([Product].self, forKey: .products)
		self.storeLocation = try container.decode(Geolocation.self, forKey: .storeLocation)
		self.destinationLocation = try container.decode(Geolocation.self, forKey: .destinationLocation)
	}
	
	func getAsDictionary() -> [String: Any] {
		return [
			CodingKeys.id.rawValue: id,
			CodingKeys.orderNumber.rawValue: orderNumber,
			CodingKeys.orderStatus.rawValue: orderStatus.rawValue,
			CodingKeys.totalPrice.rawValue: totalPrice,
			CodingKeys.products.rawValue: products.map({ $0.getAsDictionary() }),
			CodingKeys.storeLocation.rawValue: storeLocation.getAsDictionary(),
			CodingKeys.destinationLocation.rawValue: destinationLocation.getAsDictionary()
		]
	}
	
	func getOrderToTest() -> Order {
		return Order(
			id: UUID().uuidString,
			orderNumber: "ABC-000001",
			orderStatus: .outForDelivery,
			totalPrice: 1200.00,
			products: Product.getProductsToTest(),
			storeLocation: .init(latitude: 19.4326, longitude: -99.1332),
			destinationLocation: .init(latitude: 19.4200, longitude: -99.1500)
		)
	}
}
