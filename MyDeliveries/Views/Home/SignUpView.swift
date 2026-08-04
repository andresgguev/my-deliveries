import SwiftUI

struct SignUpView: View {
	@Environment(UserData.self) var userData
	@Bindable var viewModel: SignUpViewModel = SignUpViewModel()
	
	var body: some View {
		VStack(spacing: 0) {
			// Nav bar
			HStack(spacing: 8) {
				Button {
					viewModel.signInViewStatus = .signIn
				} label: {
					Image(systemName: "chevron.left")
				}
				
				Spacer()
			}
			.padding()
			
			// Logo + heading
			VStack(spacing: 16) {
				RoundedRectangle(cornerRadius: 12)
					.fill(Color.primary)
					.frame(width: 44, height: 44)
					.overlay(
						Image(systemName: "cup.and.saucer.fill")
							.foregroundColor(.white)
					)
				
				VStack(spacing: 4) {
					Text("Create your account")
						.font(.title3)
						.fontWeight(.medium)
					
					Text("It only takes a minute")
						.font(.subheadline)
						.foregroundColor(.secondary)
				}
			}
			.padding(.bottom, 32)
			
			// Form fields
			VStack(spacing: 12) {
				CustomTextField(title: "Nombre completo",
												text: $viewModel.userName,
												isSecure: false)
				
				// Campo "Email"
				CustomTextField(title: "Correo electrónico",
												text: $viewModel.userEmail,
												isSecure: false,
												keyboardType: .emailAddress)
				
				// Campo "Password"
				CustomTextField(title: "Contraseña",
												text: $viewModel.userPassword,
												isSecure: true)
				
				CustomTextField(title: "Confirma tu contraseña",
												text: $viewModel.userPassword,
												isSecure: true)
				
				/*HStack(alignment: .top, spacing: 8) {
					Image(systemName: "square")
						.foregroundColor(.secondary)
					Text("I agree to the Terms of Service and Privacy Policy")
						.font(.caption)
						.foregroundColor(.secondary)
				}
				.padding(.top, 4)*/
				
				Button {
					guard viewModel.formFieldsAreValid() else { return }
					Task {
						do {
							if let user = try await viewModel.signUp() {
								userData.updateUser(user: user)
							}
						} catch {
							print(error)
						}
					}
				} label: {
					Text("Crear cuenta")
						.frame(maxWidth: .infinity)
						.padding(.vertical, 12)
				}
				.buttonStyle(.borderedProminent)
				.tint(.primary)
				.padding(.top, 4)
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
					Text("¿Ya tienes una cuenta?")
						.font(.caption)
						.foregroundColor(.secondary)
					
					Button(action: {
						viewModel.signInViewStatus = .signIn
					}) {
						Text("Inicia sesión aquí")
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
	SignUpView()
}
