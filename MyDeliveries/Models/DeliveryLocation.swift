//
//  DeliveryLocation.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation

struct DriverLocation: Equatable {
	var geolocation: Geolocation
	var progress: Double
	var status: String
}

struct Geolocation: Equatable {
	var latitude: Double
	var longitude: Double
}
