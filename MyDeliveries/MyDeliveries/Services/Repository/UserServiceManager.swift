//
//  UserServiceManager.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation
import SwiftUI

protocol UserServiceManagerProtocol {
	func signUp(user: User) async throws -> User?
	func signIn(user: User) async throws -> User?
	func deleteUser(user: User) async throws -> Bool
	func signOut() async throws -> Bool
}

class UserServiceManager: UserServiceManagerProtocol {
	private var firebaseAuth: FirebaseAuthProtocol?
	
	// MARK: Init
	init() {
		self.firebaseAuth = FirebaseAuth()
	}
	
	// MARK: Services
	func signUp(user: User) async throws -> User? {
		do {
			let signUpResult = try await firebaseAuth?.signUp(user: user)
			switch signUpResult {
				case .success(let user):
					return user
				case .failure(let error):
					throw error
				case .none:
					throw UserError.userNotCreated
			}
		} catch {
			throw error
		}
	}
	
	func signIn(user: User) async throws -> User? {
		do {
			let signInResult = try await firebaseAuth?.signIn(user: user)
			switch signInResult {
				case .success(let user):
					return user
				case .failure(let error):
					throw error
				case .none:
					throw UserError.userNotFound
			}
		} catch {
			throw error
		}
	}
	
	func signOut() async throws -> Bool {
		do {
			let signOutResult = try await firebaseAuth?.signOut()
			switch signOutResult {
				case .success:
					return true
				case .failure(let error):
					throw error
				case .none:
					throw UserError.logout
			}
		} catch {
			throw error
		}
	}
	
	func deleteUser(user: User) async throws -> Bool {
		return true
	}
	
	deinit {
		firebaseAuth = nil
	}
}
