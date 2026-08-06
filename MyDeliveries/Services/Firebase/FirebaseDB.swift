//
//  FirebaseDB.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import Foundation
import Firebase
import FirebaseFirestore

protocol FirebaseDBProtocol {
	func save(data: [String: Any]) async throws -> String
	func get<T: Codable & Sendable>(type: T.Type) async throws -> [T]
	func update(data: [String: Any], documentId: String) async throws -> Bool
	func delete() async throws -> Bool
}

enum FirebaseDBCollection: String {
	case category
	case deliveryPath = "delivery_path"
	case product
	case user
	case userProducts = "user_products"
}

class FirebaseDB: FirebaseDBProtocol {
	private let db: Firestore = Firestore.firestore()
	
	let collection: FirebaseDBCollection
	
	init(collection: FirebaseDBCollection) {
		self.collection = collection
	}
	
	func save(data: [String: Any]) async throws -> String {
		do {
			let ref = try await db.collection(collection.rawValue).addDocument(data: data)
			print("Document added with ID: \(ref.documentID)")
			return ref.documentID
		} catch {
			throw error
		}

	}
	
	func get<T: Codable & Sendable>(type: T.Type) async throws -> [T] {
		let snapshot = try await db.collection(collection.rawValue).getDocuments()
		
		return try snapshot.documents.compactMap { document -> T? in
			let data = document.data() // [String: Any], Sendable-safe dictionary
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
