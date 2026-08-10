//
//  OrderStatus.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

enum OrderStatus: String, CaseIterable, Identifiable, Codable {
	var id: String { rawValue }
	
	case pendingToConfirm = "pending_to_confirm"
	case confirmed = "confirmed"
	case preparing = "preparing"
	case outForDelivery = "out_for_delivery"
	case outForPickup = "out_for_pickup"
	case delivered = "delivered"
	
	var orderPriority: Int {
		switch self {
			case .pendingToConfirm: return 0
			case .confirmed: return 1
			case .preparing: return 2
			case .outForDelivery: return 3
			case .outForPickup: return 4
			case .delivered: return 5
		}
	}
	
	var title: String {
		switch self {
			case .pendingToConfirm: return "Esperando confirmación por parte de la tienda"
			case .confirmed: return "Orden confirmada"
			case .preparing: return "Preparando tu orden"
			case .outForDelivery: return "En reparto"
			case .delivered: return "Entregada"
			case .outForPickup: return "Fuera del domicilio para recolectar"
		}
	}
}
