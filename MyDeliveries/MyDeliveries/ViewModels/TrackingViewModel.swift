//
//  TrackingViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

protocol TrackingViewModelProtocol {
	var order: Order? { get set }
	var driverRoute: DriverRoute? { get }
	var viewState: ViewState { get set }
	func loadData() async throws -> Void
}

@Observable
class TrackingViewModel: TrackingViewModelProtocol {
	var order: Order?
	var driverRoute: DriverRoute?
	var viewState: ViewState = .fetching
	private var repository: TrackingOrderRepositoryProtocol?
	
	init() {
		self.repository = TrackingOrderRepository()
	}
	
	func loadData() async throws -> Void {
		do {
			self.viewState = .fetching
			let result = try await repository?.loadData()
			switch result {
				case .success((let order, let driverRoute)):
					self.order = order
					self.driverRoute = driverRoute
					self.viewState = .success
				case .failure(_):
					self.viewState = .error(underlyingError: TrackingError.dataNotFound)
				case .none:
					self.viewState = .error(underlyingError: TrackingError.dataNotFound)
			}
		} catch {
			self.viewState = .error(underlyingError: TrackingError.dataNotFound)
		}
	}
	
	deinit {
		self.repository = nil
	}
}
