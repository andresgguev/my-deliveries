//
//  DeliveryMapTrackingView.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import SwiftUI
import MapKit

struct DeliveryMapTrackingView: View {
	// MARK: Variables
	@State private var origin: CLLocationCoordinate2D
	@State private var destination: CLLocationCoordinate2D
	@State private var driverLocation: CLLocationCoordinate2D
	@State private var route: MKRoute?
	@State private var position: MapCameraPosition = .automatic
	
	// MARK: Constants
	private struct Constants {
		static let cornerRadius: CGFloat = 8
	}
	
	// MARK: Init
	init(origin: CLLocationCoordinate2D,
			 destination: CLLocationCoordinate2D,
			 driverLocation: CLLocationCoordinate2D) {
		self.origin = origin
		self.destination = destination
		self.driverLocation = driverLocation
	}
	
	// MARK: Body
	var body: some View {
		ZStack {
			// MARK: Map
			Map(position: $position) {
				//MARK: Origin marker
				Marker(AppConstant.mapMarkerStoreString,
							 systemImage: AppConstant.mapStoreIcon,
							 coordinate: origin)
				.tint(.orange)
				
				// MARK: Destination marker
				Marker(AppConstant.mapMarkerDestination,
							 systemImage: AppConstant.mapDestinationIcon,
							 coordinate: destination)
				.tint(.blue)
				
				// MARK: Route drawing
				if let route {
					MapPolyline(route)
						.stroke(.orange, lineWidth: 5)
				}
				
				// MARK: Driver location
				Annotation("", coordinate: driverLocation) {
					ZStack {
						Circle()
							.fill(.white)
							.frame(width: 36, height: 36)
							.shadow(radius: 3)
						
						Image(systemName: AppConstant.motorcycleIcon)
							.foregroundColor(.orange)
							.font(.system(size: 18, weight: .bold))
					}
				}
			}
			.mapControls {
				MapUserLocationButton()
				MapCompass()
			}
		}
		.task {
			await fetchRoute()
		}
	}
	
	// MARK: Logic
	private func fetchRoute() async {
		let request = MKDirections.Request()
		request.source = MKMapItem(placemark: MKPlacemark(coordinate: origin))
		request.destination = MKMapItem(placemark: MKPlacemark(coordinate: destination))
		request.transportType = .automobile // O .automobile / .walking
		
		do {
			let directions = MKDirections(request: request)
			let response = try await directions.calculate()
			self.route = response.routes.first
			
			self.simulateDriverMovement()
		} catch {
			print("Error calculando la ruta: \(error.localizedDescription)")
		}
	}
	
	/// Simula el avance del repartidor extrapolando coordenadas
	private func simulateDriverMovement() {
		guard let route = route else { return }
		
		// Obtenemos los puntos geométricos de la Polyline de la ruta
		let pointCount = route.polyline.pointCount
		var coords = [CLLocationCoordinate2D](repeating: kCLLocationCoordinate2DInvalid, count: pointCount)
		route.polyline.getCoordinates(&coords, range: NSRange(location: 0, length: pointCount))
		
		// Avanzamos suavemente por las coordenadas de la ruta
		for (index, coord) in coords.enumerated() {
			DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.5) {
				withAnimation(.linear(duration: 0.5)) {
					self.driverLocation = coord
				}
			}
		}
	}
}

#Preview {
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
