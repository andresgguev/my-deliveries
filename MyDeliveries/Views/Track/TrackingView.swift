//
//  TrackingView.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import SwiftUI
import MapKit

struct TrackingView: View {
	
	// MARK: Constants
	private struct Constants {
		static let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	}
	
	var body: some View {
		VStack(spacing: 16) {
			// MARK: Title
			Text(AppConstant.ordersTrackingStatusViewString)
				.font(AppConstant.titleFont)
			
			// MARK: Order Status
			OrderStatusView(orderNumber: "#ABC-000000000", currentStatus: .outForDelivery)
			
			// MARK: Map
			DeliveryMapTrackingView(
				origin: CLLocationCoordinate2D(
					latitude: 19.4326,
					longitude: -99.1332),
				destination: CLLocationCoordinate2D(
					latitude: 19.4200,
					longitude: -99.1500),
				driverLocation: CLLocationCoordinate2D(
					latitude: 19.4326,
					longitude: -99.1332)
			)
		}
		.padding()
	}
}

#Preview {
	TrackingView()
}
