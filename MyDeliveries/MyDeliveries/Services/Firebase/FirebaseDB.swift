//
//  FirebaseDB.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import Foundation
import Firebase
import FirebaseFirestore

struct FirebaseDBQueryOptions {
	var limit: Int?
	var whereField: String?
	var whereValue: Any?
	var operatorType: QueryFilterOperator?
	
	enum QueryFilterOperator {
		case equalTo
		case notEqualTo
		case greaterThan
		case greaterThanOrEqualTo
		case lessThan
		case lessThanOrEqualTo
	}
}

protocol FirebaseDBProtocol {
	func save(data: [String: Any]) async throws -> String
	func get<T: Codable & Sendable>(type: T.Type, queryOptions: FirebaseDBQueryOptions?) async throws -> [T]
	func update(data: [String: Any], documentId: String) async throws -> Bool
	func delete() async throws -> Bool
}

enum FirebaseDBCollection: String {
	case category
	case driverRoute = "driver_route"
	case product
	case user
	case userProducts = "user_products"
	case userOrders = "user_orders"
	case userOrderProducts = "user_order_products"
}

class FirebaseDB: FirebaseDBProtocol {
	// MARK: Variables
	private let db: Firestore = Firestore.firestore()
	let collection: FirebaseDBCollection
	
	init(collection: FirebaseDBCollection) {
		self.collection = collection
	}
	
	// MARK: Utility methods
	func addQueryOptions(_ query: inout CollectionReference, with options: FirebaseDBQueryOptions) -> CollectionReference {
		if let field = options.whereField, let value = options.whereValue, let operatorType = options.operatorType {
			switch operatorType {
				case .equalTo:
					query.whereField(field, isEqualTo: value)
				case .notEqualTo:
					query.whereField(field, isNotEqualTo: value)
				case .greaterThan:
					query.whereField(field, isGreaterThan: value)
				case .greaterThanOrEqualTo:
					query.whereField(field, isGreaterThanOrEqualTo: value)
				case .lessThan:
					query.whereField(field, isLessThan: value)
				case .lessThanOrEqualTo:
					query.whereField(field, isLessThanOrEqualTo: value)
			}
		}
		
		if let limit = options.limit {
			query.limit(to: limit)
		}
		
		return query
	}
	
	// MARK: Protocol methods
	func save(data: [String: Any]) async throws -> String {
		do {
			let ref = try await db.collection(collection.rawValue).addDocument(data: data)
			print("Document added with ID: \(ref.documentID)")
			return ref.documentID
		} catch {
			throw error
		}

	}
	
	func get<T: Codable & Sendable>(type: T.Type, queryOptions: FirebaseDBQueryOptions?) async throws -> [T] {
		var query = db.collection(collection.rawValue)
		
		if let queryOptions {
			query = addQueryOptions(&query, with: queryOptions)
		}
		
		let snapshot = try await query.getDocuments()
		return try snapshot.documents.compactMap { document -> T? in
			let data = document.data()
			let jsonData = try JSONSerialization.data(withJSONObject: data)
			return try JSONDecoder().decode(T.self, from: jsonData)
		}
	}
	
	func update(data: [String: Any], documentId: String) async throws -> Bool {
		let docRef = db.collection(collection.rawValue).document(documentId)
		do {
			try await docRef.updateData(data)
			return true
		} catch {
			throw error
		}
	}
	
	func delete() async throws -> Bool {
		return true
	}
	
	/// Fetch a single document by ID and decode it into `T`.
	func fetchDocument<T: Decodable>(
		_ collectionPath: String,
		documentId: String,
		as type: T.Type = T.self
	) async throws -> T {
		let document = try await db.collection(collectionPath).document(documentId).getDocument()
		return try document.data(as: T.self)
	}
	
	/// Fetch a collection with a query applied.
	func fetchCollection<T: Decodable>(
		query: Query,
		as type: T.Type = T.self
	) async throws -> [T] {
		let snapshot = try await query.getDocuments()
		return try snapshot.documents.map { try $0.data(as: T.self) }
	}
}
