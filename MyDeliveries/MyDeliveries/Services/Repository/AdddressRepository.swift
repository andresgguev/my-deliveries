//
//  AdddressRepository.swift
//  MyDeliveries
//
//  Created by Andres on 05/08/26.
//

import Foundation

// MARK: Protocol
protocol AddressRepositoryProtocol {
	// MARK: Methods
	func getAddresses() async throws -> Result<[Address], Error>
	func saveAddress(_ address: Address) async throws -> Result<Address, Error>
	func deleteAddress(_ address: Address) async throws -> Result<Bool, Error>
	func updateAddress(_ address: Address) async throws -> Result<Address, Error>
}

class AdddressRepository: AddressRepositoryProtocol {
	private var firebaseDB: FirebaseDB?
	
	init(firebaseDB: FirebaseDB) {
		self.firebaseDB = firebaseDB
	}
	
	func getAddresses() async throws -> Result<[Address], any Error> {
		do {
			let addresses = try await firebaseDB?.get(type: Address.self, queryOptions: nil)
			return .success(addresses ?? [])
		} catch {
			return .failure(error)
		}
	}
	
	func saveAddress(_ address: Address) async throws -> Result<Address, any Error> {
		do {
			var addressSaved = address
			let addressId = try await firebaseDB?.save(data: address.getAsDictionary())
			addressSaved.id = addressId ?? ""
			return .success(address)
		} catch {
			return .failure(error)
		}
	}
	
	func deleteAddress(_ address: Address) async throws -> Result<Bool, any Error> {
		do {
			let isDeleted = try await firebaseDB?.delete()
			return .success(isDeleted ?? true)
		} catch {
			return .failure(error)
		}
	}
	
	func updateAddress(_ address: Address) async throws -> Result<Address, any Error> {
		do {
			let updateComplete = try await firebaseDB?.update(data: address.getAsDictionary(), documentId: address.id)
			return .success(address)
		} catch {
			return .failure(error)
		}
	}
}
