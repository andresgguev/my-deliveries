//
//  AdressDetailView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

struct AddressFormView: View {
	@Environment(\.dismiss) private var dismiss
	@Environment(UserData.self) private var userData
	
	// Recibimos la dirección si estamos editando (opcional)
	let addressToEdit: Address?
	
	// Callback para guardar el resultado en la vista padre/ViewModel
	var onSave: (Address) -> Void
	
	// Campos del formulario
	@State private var alias: String = ""
	@State private var streetAndNumber: String = ""
	@State private var apartmentOrNotes: String = ""
	@State private var city: String = ""
	@State private var postalCode: String = ""
	@State private var isDefault: Bool = false
	
	// Icono seleccionado para la dirección (Casa, Oficina, Otro)
	@State private var selectedIcon: String = "house.fill"
	
	// Colores del tema
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	// Determina si estamos editando o creando
	private var isEditing: Bool {
		addressToEdit != nil
	}
	
	// Validación básica
	private var isFormValid: Bool {
		!alias.trimmingCharacters(in: .whitespaces).isEmpty &&
		!streetAndNumber.trimmingCharacters(in: .whitespaces).isEmpty
	}
	
	init(addressToEdit: Address? = nil, onSave: @escaping (Address) -> Void) {
		self.addressToEdit = addressToEdit
		self.onSave = onSave
		
		// Si estamos en modo edición, prellenamos las variables de estado
		if let address = addressToEdit {
			_alias = State(initialValue: address.title)
			_streetAndNumber = State(initialValue: address.address)
			_isDefault = State(initialValue: address.isDefault)
			_selectedIcon = State(initialValue: address.title == "Oficina" ? "building.2.fill" : "house.fill")
		}
	}
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 20) {				// 1. Selector de Tipo / Icono
				VStack(alignment: .leading, spacing: 10) {
					Text("TIPO DE DIRECCIÓN")
						.font(.system(size: 12, weight: .bold))
						.foregroundColor(.gray)
					
					HStack(spacing: 12) {
						AddressTypePill(
							title: "Casa",
							icon: "house.fill",
							isSelected: selectedIcon == "house.fill",
							activeColor: activeColor
						) {
							selectedIcon = "house.fill"
							if alias.isEmpty || alias == "Oficina" || alias == "Otro" { alias = "Casa" }
						}
						
						AddressTypePill(
							title: "Oficina",
							icon: "building.2.fill",
							isSelected: selectedIcon == "building.2.fill",
							activeColor: activeColor
						) {
							selectedIcon = "building.2.fill"
							if alias.isEmpty || alias == "Casa" || alias == "Otro" { alias = "Oficina" }
						}
						
						AddressTypePill(
							title: "Otro",
							icon: "mappin.circle.fill",
							isSelected: selectedIcon == "mappin.circle.fill",
							activeColor: activeColor
						) {
							selectedIcon = "mappin.circle.fill"
							if alias == "Casa" || alias == "Oficina" { alias = "" }
						}
					}
				}
				
				// 2. Campos de Entrada
				VStack(alignment: .leading, spacing: 16) {
					CustomInputField(
						label: "Nombre / Alias",
						placeholder: "Ej. Casa, Trabajo, Depa de Ana",
						text: $alias
					)
					
					CustomInputField(
						label: "Calle y Número",
						placeholder: "Ej. Av. Principal 123",
						text: $streetAndNumber
					)
					
					CustomInputField(
						label: "Piso / Departamento / Referencias (Opcional)",
						placeholder: "Ej. Depto 4B, Portón blanco",
						text: $apartmentOrNotes
					)
					
					HStack(spacing: 12) {
						CustomInputField(
							label: "Ciudad",
							placeholder: "Ej. CDMX",
							text: $city
						)
						
						CustomInputField(
							label: "Código Postal",
							placeholder: "Ej. 03100",
							text: $postalCode,
							keyboardType: .numberPad
						)
					}
				}
				
				// 3. Opciones Adicionales
				VStack(spacing: 0) {
					Toggle(isOn: $isDefault) {
						VStack(alignment: .leading, spacing: 4) {
							Text("Establecer como predeterminada")
								.font(.system(size: 15, weight: .medium))
								.foregroundColor(titleColor)
							Text("Usar esta dirección para envíos rápidos")
								.font(.system(size: 12))
								.foregroundColor(.gray)
						}
					}
					.tint(activeColor)
					.padding(16)
				}
				.background(Color.white)
				.cornerRadius(16)
				
				Spacer(minLength: 20)
				
				// 4. Botón Guardar
				Button(action: saveAddress) {
					Text(isEditing ? "Guardar cambios" : "Agregar dirección")
						.font(.system(size: 16, weight: .bold))
						.foregroundColor(.white)
						.frame(maxWidth: .infinity)
						.padding(.vertical, 16)
						.background(isFormValid ? activeColor : Color.gray.opacity(0.4))
						.cornerRadius(12)
				}
				.disabled(!isFormValid)
			}
			.padding(20)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle(isEditing ? "Editar dirección" : "Nueva dirección")
		.navigationBarTitleDisplayMode(.inline)
	}
	
	private func saveAddress() {
		let fullAddress = apartmentOrNotes.isEmpty ? streetAndNumber : "\(streetAndNumber), \(apartmentOrNotes)"
		
		let savedItem = Address(
			id: addressToEdit?.id ?? UUID().uuidString,
			title: alias.isEmpty ? "Dirección" : alias,
			address: fullAddress,
			isDefault: isDefault,
			userId: userData.user?.id ?? ""
		)
		
		onSave(savedItem)
		dismiss()
	}
}

// MARK: - Componentes Reutilizables

struct AddressTypePill: View {
	let title: String
	let icon: String
	let isSelected: Bool
	let activeColor: Color
	let action: () -> Void
	
	var body: some View {
		Button(action: action) {
			HStack(spacing: 8) {
				Image(systemName: icon)
					.font(.system(size: 14))
				Text(title)
					.font(.system(size: 14, weight: .semibold))
			}
			.foregroundColor(isSelected ? .white : .gray)
			.padding(.horizontal, 16)
			.padding(.vertical, 10)
			.background(isSelected ? activeColor : Color.white)
			.cornerRadius(10)
			.shadow(color: Color.black.opacity(isSelected ? 0.1 : 0.02), radius: 4, x: 0, y: 2)
		}
		.buttonStyle(.plain)
	}
}

struct CustomInputField: View {
	let label: String
	let placeholder: String
	@Binding var text: String
	var keyboardType: UIKeyboardType = .default
	
	var body: some View {
		VStack(alignment: .leading, spacing: 6) {
			Text(label)
				.font(.system(size: 12, weight: .bold))
				.foregroundColor(.gray)
			
			TextField(placeholder, text: $text)
				.keyboardType(keyboardType)
				.padding(14)
				.background(Color.white)
				.cornerRadius(12)
				.font(.system(size: 15))
				.shadow(color: Color.black.opacity(0.02), radius: 4, x: 0, y: 2)
		}
	}
}

#Preview {
	AddressFormView() { _ in
		
	}
}
