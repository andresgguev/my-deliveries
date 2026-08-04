//
//  PaymentMethodsView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct PaymentMethodsView: View {
	@State private var selectedMethod: String = "visa"
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	var body: some View {
		ScrollView {
			LazyVStack(spacing: 12) {
				
				// Opción Visa / Mastercard
				PaymentOptionRow(
					id: "visa",
					icon: "creditcard.fill",
					title: "•••• •••• •••• 4242",
					subtitle: "Expira 12/28",
					selectedMethod: $selectedMethod,
					activeColor: activeColor,
					titleColor: titleColor
				)
				
				// Opción Apple Pay
				PaymentOptionRow(
					id: "apple_pay",
					icon: "apple.logo",
					title: "Apple Pay",
					subtitle: "Configuración rápida",
					selectedMethod: $selectedMethod,
					activeColor: activeColor,
					titleColor: titleColor
				)
				
				// Opción Efectivo
				PaymentOptionRow(
					id: "cash",
					icon: "banknote.fill",
					title: "Efectivo contra entrega",
					subtitle: "Paga al recibir tu pedido",
					selectedMethod: $selectedMethod,
					activeColor: activeColor,
					titleColor: titleColor
				)
			}
			.padding(20)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle("Métodos de pago")
		.navigationBarTitleDisplayMode(.inline)
	}
}

struct PaymentOptionRow: View {
	let id: String
	let icon: String
	let title: String
	let subtitle: String
	@Binding var selectedMethod: String
	let activeColor: Color
	let titleColor: Color
	
	var body: some View {
		Button(action: { selectedMethod = id }) {
			HStack(spacing: 16) {
				Image(systemName: icon)
					.font(.system(size: 20))
					.foregroundColor(titleColor)
					.frame(width: 40, height: 40)
					.background(Color.gray.opacity(0.1))
					.cornerRadius(10)
				
				VStack(alignment: .leading, spacing: 2) {
					Text(title)
						.font(.system(size: 15, weight: .bold))
						.foregroundColor(titleColor)
					
					Text(subtitle)
						.font(.system(size: 13))
						.foregroundColor(.gray)
				}
				
				Spacer()
				
				Image(systemName: selectedMethod == id ? "checkmark.circle.fill" : "circle")
					.font(.system(size: 22))
					.foregroundColor(selectedMethod == id ? activeColor : .gray.opacity(0.4))
			}
			.padding(16)
			.background(Color.white)
			.cornerRadius(16)
			.shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 2)
		}
		.buttonStyle(.plain)
	}
}

#Preview {
    PaymentMethodsView()
}
