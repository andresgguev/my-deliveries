//
//  DriverRoute+Geolocation.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation
import MapKit

nonisolated struct DriverRoute: Equatable, Codable, Sendable {
	var route: [Geolocation]
}

nonisolated struct Geolocation: Equatable, Codable {
	var latitude: Double
	var longitude: Double
	
	func getAsDictionary() -> [String: Double] {
		return [
			"latitude": latitude,
			"longitude": longitude
		]
	}
	
	func getAsCLLocationCoordinate2D() -> CLLocationCoordinate2D {
		return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
	}
}
