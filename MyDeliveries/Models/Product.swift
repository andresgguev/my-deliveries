//
//  Product.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation

nonisolated struct Product: Codable, Identifiable {
	var id: String
	var name: String
	var description: String
	var price: Double
	var category: String
	var rating: Double
	var imageURL: String
	var quantity: Int = 0
	
	nonisolated private enum CodingKeys: String, CodingKey {
		case id
		case name
		case description
		case price
		case category
		case rating
		case imageURL = "image_url"
	}
	
	init(id: String,
			 name: String,
			 description: String,
			 price: Double,
			 category: String,
			 rating: Double,
			 imageURL: String) {
		self.id = id
		self.name = name
		self.description = description
		self.price = price
		self.category = category
		self.rating = rating
		self.imageURL = imageURL
	}
	
	init(id: String,
			 name: String,
			 description: String,
			 price: Double,
			 category: String,
			 rating: Double,
			 imageURL: String,
			 quantity: Int) {
		self.id = id
		self.name = name
		self.description = description
		self.price = price
		self.category = category
		self.rating = rating
		self.imageURL = imageURL
		self.quantity = quantity
	}
	
	func getImageURL() -> URL? {
		return URL(string: imageURL)
	}
	
	static func getProductToTest() -> Product {
		return Product(id: UUID().uuidString,
									 name: "Product",
									 description: "Description",
									 price: 120,
									 category: "Category",
									 rating: Double.random(in: 0...5),
									 imageURL: "https://images.pexels.com/photos/12932409/pexels-photo-12932409.jpeg?auto=compress&cs=tinysrgb&w=800",
		quantity: Int.random(in: 1...5))
	}
	
	func getAsDictionary() -> [String: Any] {
		var dict: [String: Any] = [:]
		dict["id"] = id
		dict["name"] = name
		dict["description"] = description
		dict["price"] = price
		dict["category"] = category
		dict["rating"] = rating
		dict["image_url"] = imageURL
		return dict
	}
	
	init(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		self.id = try container.decode(String.self, forKey: .id)
		self.name = try container.decode(String.self, forKey: .name)
		self.description = try container.decode(String.self, forKey: .description)
		self.price = try container.decode(Double.self, forKey: .price)
		self.category = try container.decode(String.self, forKey: .category)
		self.rating = try container.decode(Double.self, forKey: .rating)
		self.imageURL = try container.decode(String.self, forKey: .imageURL)
	}
}

struct CartItem: Identifiable {
	let id: UUID
	let product: Product
	var quantity: Int
}
