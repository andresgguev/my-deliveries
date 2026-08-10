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
	private var userOrdersFirebase: FirebaseDBProtocol?
	private var driverRouteFirebase: FirebaseDBProtocol?
	
	init() {
		self.userOrdersFirebase = FirebaseDB(collection: .userOrders)
		self.driverRouteFirebase = FirebaseDB(collection: .driverRoute)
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
			let queryOptions = FirebaseDBQueryOptions(limit: 1,
																								whereField: Order.CodingKeys.orderStatus.rawValue,
																								whereValue: OrderStatus.delivered.rawValue,
																								operatorType: .notEqualTo)
			let orderResponse = try await userOrdersFirebase?.get(type: Order.self, queryOptions: queryOptions)
			return orderResponse?.first
		} catch {
			throw error
		}
	}
	
	func getDriverLocation() async throws -> DriverRoute? {
		do {
			let driverRoute = try await driverRouteFirebase?.get(type: DriverRoute.self, queryOptions: nil)
			return driverRoute?.first
		} catch {
			throw error
		}
	}
	
	deinit {
		self.userOrdersFirebase = nil
		self.driverRouteFirebase = nil
	}
}
