//
//  OrderStatusView.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import SwiftUI

struct OrderStatusView: View {
	// MARK: Variables and Environment
	@State var order: Order
	
	private struct Constants {
		static let activeColor = Color.orange
		static let inactiveColor = Color.gray.opacity(0.3)
		static let primaryTextColor = Color(red: 20/255, green: 24/255, blue: 40/255)
		static let subtitleTextColor = Color.gray.opacity(0.8)
		static let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	}
	
	// MARK: Body
	var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			// MARK: Order tracking status
			VStack(alignment: .leading, spacing: 16) {
				Text("\(AppConstant.orderTrackingSubtitleStrig) \(order.orderNumber)")
					.font(AppConstant.subtitleFont)
					.foregroundColor(Constants.subtitleTextColor)
					.padding(.bottom, 8)
				
				// MARK: Timeline
				VStack(alignment: .leading, spacing: 0) {
					ForEach(OrderStatus.allCases) { status in
						TimelineRowView(
							status: status,
							currentStatus: order.orderStatus,
							isLast: status == OrderStatus.allCases.last,
							activeColor: Constants.activeColor,
							inactiveColor: Constants.inactiveColor,
							primaryTextColor: Constants.primaryTextColor,
							subtitleTextColor: Constants.subtitleTextColor
						)
					}
				}
			}
			.padding(24)
			.frame(maxWidth: .infinity, alignment: .leading)
			.background(Color.white)
			.cornerRadius(16)
			.shadow(color: Color.black.opacity(0.02), radius: 8, x: 0, y: 2)
		}
	}
}

#Preview {
	ZStack {
		let order = Order(id: "000000",
											orderNumber: "#ABC-000000000",
											orderStatus: .preparing)
	}
}
