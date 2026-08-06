//
//  OrderHistoryView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct OrderItem: Identifiable, Hashable {
	let id: String
	let date: String
	let itemsDescription: String
	let total: Double
	let status: String
	let isDelivered: Bool
}

struct OrderHistoryView: View {
	var orders: [OrderItem] = [
		OrderItem(id: "#DLV-20260727", date: "4 Aug 2026", itemsDescription: "Gourmet Burger, Fries & Soda", total: 194.00, status: "Out for delivery", isDelivered: false),
		OrderItem(id: "#DLV-20260615", date: "15 Jun 2026", itemsDescription: "Pepperoni Pizza, Garlic Knots", total: 245.50, status: "Delivered", isDelivered: true),
		OrderItem(id: "#DLV-20260510", date: "10 May 2026", itemsDescription: "Sushi Combo Box", total: 320.00, status: "Delivered", isDelivered: true)
	]
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	enum OrderHistoryRoute: Hashable {
		case detail(OrderItem)
	}
	
	var body: some View {
		ScrollView {
			LazyVStack(spacing: 12) {
				ForEach(orders) { order in
					NavigationLink(value: OrderHistoryRoute.detail(order), label: {
						OrderCellView(order: order)
					})
				}
			}
			.padding(20)
		}
		.navigationDestination(for: OrderHistoryRoute.self) { order in
			OrderDetailView()
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle("Historial de pedidos")
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
	OrderHistoryView()
}
