//
//  TextField.swift
//  MyDeliveries
//
//  Created by Andres on 24/07/26.
//
import SwiftUI

struct CustomTextField: View {
	let title: String
	var placeholder: String? = nil
	@Binding var text: String
	var isSecure: Bool = false
	var keyboardType: UIKeyboardType = .default
	

	var body: some View {
		VStack(alignment: .leading, spacing: 5) {
			Text(title)
				.font(.system(size: 14))
				.foregroundColor(.black.opacity(0.8))
				.fontWeight(.medium)
			
			Group {
				if isSecure {
					SecureField(placeholder ?? "", text: $text)
						.textFieldStyle(.roundedBorder)
				} else {
					TextField(placeholder ?? "", text: $text)
						.textFieldStyle(.roundedBorder)
						.keyboardType(keyboardType)
						.autocapitalization(.none)
				}
			}
			.font(.system(size: 12))
			.foregroundColor(.black)
		}
	}
}

#Preview {
	CustomTextField(title: "", text: .constant(""), isSecure: false, keyboardType: .default)
	CustomTextField(title: "", text: .constant(""), isSecure: true)
}
