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
	var storeLocation: Geolocation
	var destinationLocation: Geolocation
	
	nonisolated enum CodingKeys: String, CodingKey {
		case id
		case orderNumber = "order_number"
		case orderStatus = "order_status"
		case storeLocation = "store_location"
		case destinationLocation = "destination_location"
	}
	
	mutating func decode(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		self.id = try container.decode(String.self, forKey: .id)
		self.orderNumber = try container.decode(String.self, forKey: .orderNumber)
		self.orderStatus = try container.decode(OrderStatus.self, forKey: .orderStatus)
		self.storeLocation = try container.decode(Geolocation.self, forKey: .storeLocation)
		self.destinationLocation = try container.decode(Geolocation.self, forKey: .destinationLocation)
	}
	
	func getOrderToTest() -> Order {
		return Order(
			id: UUID().uuidString,
			orderNumber: "ABC-000001",
			orderStatus: .outForDelivery,
			storeLocation: .init(latitude: 19.4326, longitude: -99.1332),
			destinationLocation: .init(latitude: 19.4200, longitude: -99.1500)
		)
	}
}
