//
//  CustomButton.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//

import SwiftUI

struct CustomButton: View {
	let text: String
	let action: () -> Void
	let buttonType: ButtonType
	
	enum ButtonType {
		case primary
		case secondary
		case cancel
		case loginWithApple
		case loginWithGoogle
	}
	
	init(text: String,
			 buttonType: ButtonType = .primary,
			 action: @escaping () -> Void) {
		self.text = text
		self.action = action
		self.buttonType = buttonType
	}
	
	var body: some View {
		Button {
			action()
		} label: {
			Text(text)
				.tint(.white)
		}
		.applyCustomStyle(backgroundColor: getColor())
	}
	
	private func getColor() -> Color {
		switch buttonType {
			case .primary:
				return .blue
			case .secondary:
				return .black
			case .cancel:
				return .red
			case .loginWithApple:
				return .white
				case .loginWithGoogle:
				return .red.opacity(0.9)
		}
	}
}

private extension Button {
	func applyCustomStyle(backgroundColor: Color) -> some View {
		self
			.frame(width: 200, height: 35, alignment: .center)
			.font(.system(size: 16, weight: .bold))
			.foregroundColor(.white)
			.background(backgroundColor)
			.clipShape(RoundedRectangle(cornerRadius: 5.0, style: .continuous))
			.shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 0)
	}
}

#Preview {
	VStack(spacing: 20) {
		CustomButton(text: "String", buttonType: .primary, action: {})
		
		CustomButton(text: "String", buttonType: .secondary, action: {})
		
		CustomButton(text: "String", buttonType: .cancel, action: {})
	}
}
