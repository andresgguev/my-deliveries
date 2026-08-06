//
//  TrackingOrderRepository.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

typealias TrackingOrderDataResult = Result<(order: Order?, driverRoute: DriverRoute?), Error>

protocol TrackingOrderRepositoryProtocol {
	func loadData() async throws -> TrackingOrderDataResult
	func getCurrentOrder() async throws -> Order?
	func getDriverLocation() async throws -> DriverRoute?
}

class TrackingOrderRepository: TrackingOrderRepositoryProtocol {
	private var firebaseDB: FirebaseDBProtocol?
	
	init(firebaseDB: FirebaseDBProtocol) {
		self.firebaseDB = firebaseDB
	}
	
	func loadData() async throws -> TrackingOrderDataResult {
		do {
			let order = try await getCurrentOrder()
			let driverRoute = try await getDriverLocation()
			return .success((order: order, driverRoute: driverRoute))
		} catch {
			return .failure(error)
		}
	}
	
	func getCurrentOrder() async throws -> Order? {
		do {
			let orderResponse = try await firebaseDB?.get(type: Order.self)
			return orderResponse?.first
		} catch {
			throw error
		}
	}
	
	func getDriverLocation() async throws -> DriverRoute? {
		do {
			let driverRoute = try await firebaseDB?.get(type: DriverRoute.self)
			return driverRoute?.first
		} catch {
			throw error
		}
	}
}
