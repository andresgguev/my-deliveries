//
//  SignUpViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation
import SwiftUI
import Combine

protocol SignUpViewModelProtocol {
	func signIn() async throws -> User?
	func signUp() async throws -> User?
}

@Observable
class SignUpViewModel: SignUpViewModelProtocol, ObservableObject {
	private var serviceManager: UserServiceManager
	var userName: String
	var userEmail: String
	var userPassword: String
	var signInViewStatus: SignInViewStatus
	var currentViewState: ViewState = .success
	
	enum SignInViewStatus {
		case signIn
		case signUp
	}
	
	init() {
		self.serviceManager = UserServiceManager()
		self.userName = ""
		self.userEmail = "andresgguev@hotmail.com"
		self.userPassword = "Andres123"
		self.signInViewStatus = .signIn
	}
	
	func formFieldsAreValid() -> Bool {
		return !userName.isEmpty && !userEmail.isEmpty && !userPassword.isEmpty
	}
	
	func signIn() async throws -> User? {
		do {
			let user = User(email: userEmail, password: userPassword)
			return try await serviceManager.signIn(user: user)
		} catch {
			throw error
		}
	}
	
	func signUp() async throws -> User? {
		do {
			let user = User(name: userName, email: userEmail, password: userPassword)
			return try await serviceManager.signUp(user: user)
		} catch {
			throw error
		}
	}
}
