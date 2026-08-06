//
//  OrderDetailView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

// MARK: - Models
struct SelectedOrderItem: Identifiable {
	let id = UUID()
	let name: String
	let quantity: Int
	let price: Double
}

struct OrderDetailModel: Identifiable {
	let id: String
	let date: String
	let status: String
	let isDelivered: Bool
	let items: [SelectedOrderItem]
	let deliveryAddress: String
	let paymentMethod: String
	
	var subtotal: Double {
		items.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
	}
	
	var deliveryFee: Double { 25.00 }
	
	var totalPrice: Double {
		subtotal + deliveryFee
	}
}

// MARK: - Main View
struct OrderDetailView: View {
	// Sample Orders
	@State private var orders: [OrderDetailModel] = [
		OrderDetailModel(
			id: "#DLV-20260727",
			date: "4 Aug 2026",
			status: "Out for delivery",
			isDelivered: false,
			items: [
				SelectedOrderItem(name: "Gourmet Burger", quantity: 1, price: 149.00),
				SelectedOrderItem(name: "French Fries", quantity: 1, price: 45.00)
			],
			deliveryAddress: "Av. Principal 123, Depto 4B",
			paymentMethod: "Visa •••• 4242"
		),
		OrderDetailModel(
			id: "#DLV-20260615",
			date: "15 Jun 2026",
			status: "Delivered",
			isDelivered: true,
			items: [
				SelectedOrderItem(name: "Pepperoni Pizza", quantity: 1, price: 210.00),
				SelectedOrderItem(name: "Garlic Knots", quantity: 2, price: 35.50)
			],
			deliveryAddress: "Edificio Central, Oficina 802",
			paymentMethod: "Apple Pay"
		),
		OrderDetailModel(
			id: "#DLV-20260510",
			date: "10 May 2026",
			status: "Delivered",
			isDelivered: true,
			items: [
				SelectedOrderItem(name: "Sushi Combo Box", quantity: 1, price: 320.00)
			],
			deliveryAddress: "Av. Principal 123, Depto 4B",
			paymentMethod: "Cash on delivery"
		)
	]
	
	@State private var selectedOrderId: String = "#DLV-20260727"
	
	// Theme Colors
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	private var selectedOrder: OrderDetailModel {
		orders.first(where: { $0.id == selectedOrderId }) ?? orders[0]
	}
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 20) {
				
				// Header
				Text("Select an Order")
					.font(.system(size: 22, weight: .bold))
					.foregroundColor(titleColor)
					.padding(.horizontal, 20)
				
				// Horizontal Order Picker
				ScrollView(.horizontal, showsIndicators: false) {
					HStack(spacing: 12) {
						ForEach(orders) { order in
							OrderPillButton(
								order: order,
								isSelected: order.id == selectedOrderId,
								activeColor: activeColor,
								titleColor: titleColor
							) {
								withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
									selectedOrderId = order.id
								}
							}
						}
					}
					.padding(.horizontal, 20)
				}
				
				// Detailed Info Card
				VStack(alignment: .leading, spacing: 20) {
					
					// Order Header & Status Badge
					HStack {
						VStack(alignment: .leading, spacing: 4) {
							Text("Order Details")
								.font(.system(size: 14, weight: .semibold))
								.foregroundColor(.gray)
							Text(selectedOrder.id)
								.font(.system(size: 20, weight: .bold))
								.foregroundColor(titleColor)
						}
						
						Spacer()
						
						Text(selectedOrder.status)
							.font(.system(size: 13, weight: .bold))
							.foregroundColor(selectedOrder.isDelivered ? .green : activeColor)
							.padding(.horizontal, 12)
							.padding(.vertical, 6)
							.background(
								(selectedOrder.isDelivered ? Color.green : activeColor).opacity(0.12)
							)
							.cornerRadius(20)
					}
					
					Divider()
					
					// Items List
					VStack(alignment: .leading, spacing: 12) {
						Text("Items")
							.font(.system(size: 14, weight: .bold))
							.foregroundColor(.gray)
						
						ForEach(selectedOrder.items) { item in
							HStack {
								Text("\(item.quantity)x")
									.font(.system(size: 15, weight: .bold))
									.foregroundColor(activeColor)
								
								Text(item.name)
									.font(.system(size: 15))
									.foregroundColor(titleColor)
								
								Spacer()
								
								Text("$\(item.price * Double(item.quantity), specifier: "%.2f")")
									.font(.system(size: 15, weight: .medium))
									.foregroundColor(titleColor)
							}
						}
					}
					
					Divider()
					
					// Delivery & Payment Info
					VStack(alignment: .leading, spacing: 12) {
						HStack(spacing: 12) {
							Image(systemName: "mappin.circle.fill")
								.foregroundColor(activeColor)
								.font(.title3)
							VStack(alignment: .leading) {
								Text("Delivery Address")
									.font(.system(size: 12))
									.foregroundColor(.gray)
								Text(selectedOrder.deliveryAddress)
									.font(.system(size: 14, weight: .medium))
									.foregroundColor(titleColor)
							}
						}
						
						HStack(spacing: 12) {
							Image(systemName: "creditcard.fill")
								.foregroundColor(titleColor)
								.font(.title3)
							VStack(alignment: .leading) {
								Text("Payment Method")
									.font(.system(size: 12))
									.foregroundColor(.gray)
								Text(selectedOrder.paymentMethod)
									.font(.system(size: 14, weight: .medium))
									.foregroundColor(titleColor)
							}
						}
					}
					
					Divider()
					
					// Price Summary
					VStack(spacing: 8) {
						HStack {
							Text("Subtotal")
								.foregroundColor(.gray)
							Spacer()
							Text("$\(selectedOrder.subtotal, specifier: "%.2f")")
								.foregroundColor(titleColor)
						}
						.font(.system(size: 14))
						
						HStack {
							Text("Delivery Fee")
								.foregroundColor(.gray)
							Spacer()
							Text("$\(selectedOrder.deliveryFee, specifier: "%.2f")")
								.foregroundColor(titleColor)
						}
						.font(.system(size: 14))
						
						HStack {
							Text("Total")
								.font(.system(size: 16, weight: .bold))
								.foregroundColor(titleColor)
							Spacer()
							Text("$\(selectedOrder.totalPrice, specifier: "%.2f")")
								.font(.system(size: 18, weight: .bold))
								.foregroundColor(activeColor)
						}
						.padding(.top, 4)
					}
				}
				.padding(20)
				.background(Color.white)
				.cornerRadius(20)
				.shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 3)
				.padding(.horizontal, 20)
			}
			.padding(.vertical, 16)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
	}
}

// MARK: - Order Selector Pill Component
struct OrderPillButton: View {
	let order: OrderDetailModel
	let isSelected: Bool
	let activeColor: Color
	let titleColor: Color
	let action: () -> Void
	
	var body: some View {
		Button(action: action) {
			VStack(alignment: .leading, spacing: 4) {
				Text(order.id)
					.font(.system(size: 14, weight: .bold))
					.foregroundColor(isSelected ? .white : titleColor)
				
				Text(order.date)
					.font(.system(size: 12))
					.foregroundColor(isSelected ? .white.opacity(0.8) : .gray)
			}
			.padding(.horizontal, 16)
			.padding(.vertical, 12)
			.background(isSelected ? activeColor : Color.white)
			.cornerRadius(12)
			.shadow(color: Color.black.opacity(isSelected ? 0.15 : 0.02), radius: 6, x: 0, y: 2)
		}
		.buttonStyle(.plain)
	}
}

// MARK: - Preview
struct OrderSelectionDetailView_Previews: PreviewProvider {
	static var previews: some View {
		OrderDetailView()
	}
}

#Preview {
    OrderDetailView()
}
