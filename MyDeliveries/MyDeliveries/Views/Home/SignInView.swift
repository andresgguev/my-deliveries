//
//  SignInView.swift
//  MyDeliveries
//
//  Created by Andres on 24/07/26.
//

import SwiftUI

struct SignInView: View {
	@Environment(UserData.self) var userData
	@Bindable private var viewModel: SignUpViewModel
	
	init(viewModel: SignUpViewModel) {
		self.viewModel = viewModel
	}
	
	var body: some View {
		GeometryReader { geometry in
			switch viewModel.currentViewState {
				case .fetching:
					ProgressView()
						.frame(width: geometry.size.width, height: geometry.size.height)
				default:
					loginView
			}
		}
	}
	
	var loginView: some View {
		VStack(spacing: 0) {
			// MARK: Logo + heading
			VStack(spacing: 16) {
				RoundedRectangle(cornerRadius: 12)
					.fill(Color.primary)
					.frame(width: 44, height: 44)
					.overlay(
						Image(systemName: "cup.and.saucer.fill")
							.foregroundColor(.white)
					)
				
				VStack(spacing: 4) {
					Text("¡Bienvenido!")
						.font(.title)
						.fontWeight(.medium)
					
					Text("¡Inicia sesión para que puedas seguir comprando!")
						.font(.subheadline)
						.foregroundColor(.secondary)
				}
			}
			.padding(.top, 60)
			.padding(.bottom, 32)
			
			// MARK: Form fields
			VStack(spacing: 12) {
				CustomTextField(title: "Usuario",
												placeholder: "jhon.doe@email.com",
												text: $viewModel.userEmail)
				
				CustomTextField(title: "Contraseña",
												placeholder: "",
												text: $viewModel.userEmail,
												isSecure: true)
				
				HStack {
					Spacer()
					Text("¿Olvidaste tu contraseña?")
						.font(.caption)
						.foregroundColor(.accentColor)
				}
				
				CustomButton(text: "Inicia sesión") {
					viewModel.currentViewState = .fetching
					Task {
						if let user = try await viewModel.signIn() {
							userData.updateUser(user: user)
							viewModel.currentViewState = .success
						}
					}
				}
			}
			.padding(.horizontal, 24)
			
			// Divider
			HStack {
				Rectangle().frame(height: 0.5).foregroundColor(.secondary.opacity(0.3))
				Text("or").font(.caption).foregroundColor(.secondary)
				Rectangle().frame(height: 0.5).foregroundColor(.secondary.opacity(0.3))
			}
			.padding(.horizontal, 24)
			.padding(.vertical, 20)
			
			// MARK: Social authentication
			VStack(spacing: 8) {
				Button(action: {}) {
					Label("Inicia sesión con Apple", systemImage: "apple.logo")
						.padding(.vertical, 10)
				}
				.frame(width: 200, height: 35)
				.clipShape(RoundedRectangle(cornerRadius: 5.0, style: .continuous))
				
				Button(action: {}) {
					Label("Inicia sesión con Google", systemImage: "google.fill")
						.padding(.vertical, 10)
				}
				.frame(width: 200, height: 35)
				.clipShape(RoundedRectangle(cornerRadius: 5.0, style: .continuous))
			}
			.padding(.horizontal, 24)
			
			Spacer()
			
			// MARK: Footer
			HStack {
				Spacer()
				Group {
					Text("¿Aún no tienes una cuenta?")
						.font(.caption)
						.foregroundColor(.secondary)
					
					Button(action: {
						viewModel.signInViewStatus = .signUp
					}) {
						Text("Crea una aquí")
							.font(.caption)
							.foregroundColor(.accentColor)
					}
				}
				.font(.system(size: 14))
				.padding(.bottom, 24)
				Spacer()
			}
		}
		.background(Color(.systemBackground))
	}
}

#Preview {
	SignInView(viewModel: SignUpViewModel())
}
