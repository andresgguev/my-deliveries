//
//  OrderHistoryView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct OrderItem: Identifiable {
	let id: String
	let date: String
	let itemsDescription: String
	let total: Double
	let status: String
	let isDelivered: Bool
}

struct OrderHistoryView: View {
	let orders: [OrderItem] = [
		OrderItem(id: "#DLV-20260727", date: "4 Aug 2026", itemsDescription: "Gourmet Burger, Fries & Soda", total: 194.00, status: "Out for delivery", isDelivered: false),
		OrderItem(id: "#DLV-20260615", date: "15 Jun 2026", itemsDescription: "Pepperoni Pizza, Garlic Knots", total: 245.50, status: "Delivered", isDelivered: true),
		OrderItem(id: "#DLV-20260510", date: "10 May 2026", itemsDescription: "Sushi Combo Box", total: 320.00, status: "Delivered", isDelivered: true)
	]
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	var body: some View {
		ScrollView {
			LazyVStack(spacing: 12) {
				ForEach(orders) { order in
					VStack(alignment: .leading, spacing: 12) {
						HStack {
							Text(order.id)
								.font(.system(size: 15, weight: .bold))
								.foregroundColor(titleColor)
							Spacer()
							Text(order.date)
								.font(.system(size: 13))
								.foregroundColor(.gray)
						}
						
						Text(order.itemsDescription)
							.font(.system(size: 14))
							.foregroundColor(.gray)
						
						Divider()
						
						HStack {
							Text("$\(order.total, specifier: "%.2f")")
								.font(.system(size: 16, weight: .bold))
								.foregroundColor(titleColor)
							
							Spacer()
							
							Text(order.status)
								.font(.system(size: 13, weight: .semibold))
								.foregroundColor(order.isDelivered ? .green : activeColor)
								.padding(.horizontal, 10)
								.padding(.vertical, 4)
								.background(
									(order.isDelivered ? Color.green : activeColor).opacity(0.1)
								)
								.cornerRadius(8)
						}
					}
					.padding(16)
					.background(Color.white)
					.cornerRadius(16)
					.shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 2)
				}
			}
			.padding(20)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle("Historial de pedidos")
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
    OrderHistoryView()
}
