//
//  OrderStatusView.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import SwiftUI

struct OrderStatusView: View {
	// MARK: Variables
	let orderNumber: String
	@State private var currentStatus: OrderStatus = .outForDelivery
	
	private struct Constants {
		static let activeColor = Color.orange
		static let inactiveColor = Color.gray.opacity(0.3)
		static let primaryTextColor = Color(red: 20/255, green: 24/255, blue: 40/255)
		static let subtitleTextColor = Color.gray.opacity(0.8)
		static let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	}
	
	init(orderNumber: String,
			 currentStatus: OrderStatus) {
		self.orderNumber = orderNumber
		self.currentStatus = currentStatus
	}
	
	var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			// MARK: Order tracking status
			VStack(alignment: .leading, spacing: 16) {
				Text("\(AppConstant.orderTrackingSubtitleStrig) \(orderNumber)")
					.font(AppConstant.subtitleFont)
					.foregroundColor(Constants.subtitleTextColor)
					.padding(.bottom, 8)
				
				// Timeline dinámico
				VStack(alignment: .leading, spacing: 0) {
					ForEach(OrderStatus.allCases) { status in
						TimelineRowView(
							status: status,
							currentStatus: currentStatus,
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

// MARK: - Timeline Row Subview
struct TimelineRowView: View {
	let status: OrderStatus
	let currentStatus: OrderStatus
	let isLast: Bool
	
	let activeColor: Color
	let inactiveColor: Color
	let primaryTextColor: Color
	let subtitleTextColor: Color
	
	private var isCompleted: Bool {
		status.rawValue <= currentStatus.rawValue
	}
	
	private var isCurrent: Bool {
		status == currentStatus
	}
	
	var body: some View {
		HStack(alignment: .top, spacing: 16) {
			VStack(spacing: 0) {
				Circle()
					.fill(isCompleted ? activeColor : inactiveColor)
					.frame(width: isCurrent ? 12 : 10, height: isCurrent ? 12 : 10)
					.frame(width: 14, height: 14)
				
				if !isLast {
					Rectangle()
						.fill(status.rawValue < currentStatus.rawValue ? activeColor : inactiveColor)
						.frame(width: 2, height: 32)
				}
			}
			
			Text(status.title)
				.font(.system(size: 15, weight: isCurrent ? .bold : .regular))
				.foregroundColor(
					isCurrent ? activeColor : (isCompleted ? primaryTextColor : subtitleTextColor)
				)
				.offset(y: -2)
			
			Spacer()
		}
	}
}

#Preview {
	ZStack {
		OrderStatusView(orderNumber: "#ABC-000000000", currentStatus: .confirmed)
		OrderStatusView(orderNumber: "#ABC-000000000", currentStatus: .preparing)
		OrderStatusView(orderNumber: "#ABC-000000000", currentStatus: .outForDelivery)
		OrderStatusView(orderNumber: "#ABC-000000000", currentStatus: .delivered)
	}
}
