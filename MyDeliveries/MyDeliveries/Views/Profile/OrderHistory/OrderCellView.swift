//
//  OrderCellView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct OrderCellView: View {
	// MARK: Variables
	var order: OrderItem
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	// MARK: Init
	init(order: OrderItem) {
		self.order = order
	}
	
	// MARK: Body
	var body: some View {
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

#Preview {
	OrderCellView(order: OrderItem(id: "", date: "", itemsDescription: "", total: 0.0, status: "", isDelivered: false))
}
