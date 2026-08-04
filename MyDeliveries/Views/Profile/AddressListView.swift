//
//  AddressListView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct AddressItem: Identifiable {
	let id = UUID()
	let title: String
	let address: String
	let isDefault: Bool
}

struct AddressListView: View {
	@State private var addresses: [AddressItem] = [
		AddressItem(title: "Casa", address: "Av. Principal 123, Depto 4B", isDefault: true),
		AddressItem(title: "Oficina", address: "Edificio Central, Piso 8, Oficina 802", isDefault: false)
	]
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	var body: some View {
		VStack {
			ScrollView {
				LazyVStack(spacing: 12) {
					ForEach(addresses) { item in
						HStack(spacing: 16) {
							Image(systemName: item.title == "Casa" ? "house.fill" : "building.2.fill")
								.font(.system(size: 20))
								.foregroundColor(item.isDefault ? activeColor : .gray)
								.frame(width: 40, height: 40)
								.background(item.isDefault ? activeColor.opacity(0.1) : Color.gray.opacity(0.1))
								.cornerRadius(10)
							
							VStack(alignment: .leading, spacing: 4) {
								HStack {
									Text(item.title)
										.font(.system(size: 16, weight: .bold))
										.foregroundColor(titleColor)
									
									if item.isDefault {
										Text("Predeterminada")
											.font(.system(size: 11, weight: .semibold))
											.foregroundColor(activeColor)
											.padding(.horizontal, 6)
											.padding(.vertical, 2)
											.background(activeColor.opacity(0.1))
											.cornerRadius(6)
									}
								}
								
								Text(item.address)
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
				.padding(20)
			}
			
			// Botón Agregar Dirección
			Button(action: { }) {
				HStack {
					Image(systemName: "plus")
					Text("Agregar nueva dirección")
				}
				.font(.system(size: 16, weight: .bold))
				.foregroundColor(.white)
				.frame(maxWidth: .infinity)
				.padding(.vertical, 16)
				.background(activeColor)
				.cornerRadius(12)
			}
			.padding(.horizontal, 20)
			.padding(.bottom, 10)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle("Lista de direcciones")
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
    AddressListView()
}
