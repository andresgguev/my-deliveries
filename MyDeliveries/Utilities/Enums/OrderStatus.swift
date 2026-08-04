//
//  OrderStatus.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

enum OrderStatus: Int, CaseIterable, Identifiable {
	case confirmed
	case preparing
	case outForDelivery
	case delivered
	
	var id: Int { rawValue }
	
	var title: String {
		switch self {
			case .confirmed: return "Orden confirmada"
			case .preparing: return "Preparando tu orden"
			case .outForDelivery: return "En reparto"
			case .delivered: return "Entregada"
		}
	}
}
