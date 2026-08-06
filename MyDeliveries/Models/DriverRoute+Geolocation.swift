//
//  DriverRoute+Geolocation.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation

nonisolated struct DriverRoute: Equatable, Codable, Sendable {
	var route: [Geolocation]
}

struct Geolocation: Equatable, Codable {
	var latitude: Double
	var longitude: Double
}
