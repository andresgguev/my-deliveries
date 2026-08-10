//
//  TrackingView.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import SwiftUI
import MapKit

struct TrackingView: View {
	// MARK: Variables and Environment
	@Environment(UserData.self) private var userData
	@State private var viewModel: TrackingViewModelProtocol
	
	init(viewModel: TrackingViewModelProtocol) {
		self.viewModel = viewModel
	}
	
	// MARK: Body
	var body: some View {
		VStack(spacing: 16) {
			// MARK: Title
			Text(AppConstant.ordersTrackingStatusViewString)
				.font(AppConstant.titleFont)
			
			// MARK: ViewState
			switch viewModel.viewState {
				case .fetching:
					ProgressView()
				case .success:
					// MARK: Order Status
					if let order = viewModel.order {
						OrderStatusView(order: order)
						
						// MARK: Map
						DeliveryMapTrackingView(
							origin: CLLocationCoordinate2D(
								latitude: order.storeLocation.latitude,
								longitude: order.storeLocation.longitude
							),
							destination: CLLocationCoordinate2D(
								latitude: order.destinationLocation.latitude,
								longitude: order.destinationLocation.longitude),
							driverLocation: CLLocationCoordinate2D(
								latitude: order.storeLocation.latitude,
								longitude: order.storeLocation.longitude)
						)
					} else {
						Text(AppConstant.emptyOrderTrackingView)
					}
				case .error:
					EmptyView()
			}
		}
		// MARK: Task
		.task {
			do {
				try await viewModel.loadData()
			} catch {
				viewModel.viewState = .error(underlyingError: NetworkError.genericError)
			}
		}
		.padding()
	}
}

#Preview {
	TrackingView(viewModel: TrackingViewModel())
}
