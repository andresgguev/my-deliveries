//
//  Address.swift
//  MyDeliveries
//
//  Created by Andres on 05/08/26.
//

import Foundation

nonisolated struct Address: Identifiable, Hashable, Sendable, Codable {
	var id: String
	var title: String
	var address: String
	var isDefault: Bool
	var userId: String
	
	init(id: String = UUID().uuidString,
			 title: String,
			 address: String,
			 isDefault: Bool,
			 userId: String) {
		self.id = id
		self.title = title
		self.address = address
		self.isDefault = isDefault
		self.userId = userId
	}
	
	func getAddressesToTest() -> [Address] {
		return [
			Address(title: "Casa", address: "Av. Principal 123, Depto 4B", isDefault: true, userId: "123456"),
			Address(title: "Oficina", address: "Edificio Central, Piso 8, Oficina 802", isDefault: false, userId: "123456")
		]
	}
	
	func getAsDictionary() -> [String: Any] {
		return [
			"id": id,
			"title": title,
			"address": address,
			"isDefault": isDefault,
			"user_id": userId
		]
	}
}
