//
//  TimelineRowView.swift
//  MyDeliveries
//
//  Created by Andres on 05/08/26.
//

import SwiftUI

struct TimelineRowView: View {
	// MARK: Variables and Environment
	let status: OrderStatus
	let currentStatus: OrderStatus
	let isLast: Bool
	let activeColor: Color
	let inactiveColor: Color
	let primaryTextColor: Color
	let subtitleTextColor: Color
	private var isCompleted: Bool {
		status.orderPriority <= currentStatus.orderPriority
	}
	private var isCurrent: Bool {
		status == currentStatus
	}
	
	// MARK: Body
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
