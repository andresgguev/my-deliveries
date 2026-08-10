//
//  Double.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import Foundation

extension Double {
	func getPriceFormatted() -> String {
		return "$\(String(format: "%.2f", self))"
	}
}
