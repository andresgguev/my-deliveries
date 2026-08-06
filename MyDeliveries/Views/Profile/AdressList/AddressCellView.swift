//
//  AddressCellView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct AddressCellView: View {
	@State var address: Address
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	init(address: Address) {
		self.address = address
	}
	
	var body: some View {
		HStack(spacing: 16) {
			Image(systemName: address.title == "Casa" ? "house.fill" : "building.2.fill")
				.font(.system(size: 20))
				.foregroundColor(address.isDefault ? activeColor : .gray)
				.frame(width: 40, height: 40)
				.background(address.isDefault ? activeColor.opacity(0.1) : Color.gray.opacity(0.1))
				.cornerRadius(10)
			
			VStack(alignment: .leading, spacing: 4) {
				HStack {
					Text(address.title)
						.font(.system(size: 16, weight: .bold))
						.foregroundColor(titleColor)
					
					if address.isDefault {
						Text("Predeterminada")
							.font(.system(size: 11, weight: .semibold))
							.foregroundColor(activeColor)
							.padding(.horizontal, 6)
							.padding(.vertical, 2)
							.background(activeColor.opacity(0.1))
							.cornerRadius(6)
					}
				}
				
				Text(address.address)
					.font(.system(size: 13))
					.foregroundColor(.gray)
			}
			
			Spacer()
			
			Image(systemName: "chevron.right")
				.font(.system(size: 14))
				.foregroundColor(.gray.opacity(0.5))
		}
		.padding(16)
		.background(Color.white)
		.cornerRadius(16)
		.shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 2)
	}
}

#Preview {
	AddressCellView(address: Address(title: "House",
																address: "Some street",
																isDefault: false,
																userId: "123"))
}
