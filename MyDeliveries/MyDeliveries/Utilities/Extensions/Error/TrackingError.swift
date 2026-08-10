//
//  TrackingError.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//

import Foundation

enum TrackingError: Error {
	case invalidOrderNumber
	case orderNotFound
	case dataNotFound
}
