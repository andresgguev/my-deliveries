//
//  OrderStatus.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

enum OrderStatus: String, CaseIterable, Identifiable, Codable {
	var id: String { rawValue }
	
	case confirmed = "confirmed"
	case preparing = "preparing"
	case outForDelivery = "out_for_delivery"
	case outForPickup = "out_for_pickup"
	case delivered = "delivered"
	case cancelByUser = "cancel_by_user"
	case cancelByStore = "cancel_by_store"
	
	var title: String {
		switch self {
			case .confirmed: return "Orden confirmada"
			case .preparing: return "Preparando tu orden"
			case .outForDelivery: return "En reparto"
			case .delivered: return "Entregada"
			case .outForPickup: return "Fuera del domicilio para recolectar"
			case .cancelByUser: return "Cancelada por el usuario"
			case .cancelByStore: return "Cancelada por la tienda"
		}
	}
}
