//
//  SettingsView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct SettingsView: View {
	@State private var pushNotifications = true
	@State private var orderUpdates = true
	@State private var darkMode = false
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	var body: some View {
		ScrollView {
			VStack(spacing: 16) {
				
				// Sección Notificaciones
				VStack(alignment: .leading, spacing: 12) {
					Text("NOTIFICACIONES")
						.font(.system(size: 12, weight: .bold))
						.foregroundColor(.gray)
						.padding(.leading, 4)
					
					VStack(spacing: 0) {
						Toggle(isOn: $pushNotifications) {
							Text("Notificaciones Push")
								.font(.system(size: 15, weight: .medium))
								.foregroundColor(titleColor)
						}
						.tint(activeColor)
						.padding(16)
						
						Divider().padding(.leading, 16)
						
						Toggle(isOn: $orderUpdates) {
							Text("Estado del pedido en tiempo real")
								.font(.system(size: 15, weight: .medium))
								.foregroundColor(titleColor)
						}
						.tint(activeColor)
						.padding(16)
					}
					.background(Color.white)
					.cornerRadius(16)
				}
				
				// Sección Apariencia
				VStack(alignment: .leading, spacing: 12) {
					Text("APARIENCIA")
						.font(.system(size: 12, weight: .bold))
						.foregroundColor(.gray)
						.padding(.leading, 4)
					
					VStack(spacing: 0) {
						Toggle(isOn: $darkMode) {
							Text("Modo Oscuro")
								.font(.system(size: 15, weight: .medium))
								.foregroundColor(titleColor)
						}
						.tint(activeColor)
						.padding(16)
					}
					.background(Color.white)
					.cornerRadius(16)
				}
			}
			.padding(20)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle("Configuraciones")
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
    SettingsView()
}
