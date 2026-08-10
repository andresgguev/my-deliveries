//
//  FirebaseAuth.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//

import Foundation
import FirebaseAuth

protocol FirebaseAuthProtocol {
	func getCurrentUser() -> User?
	func signIn(user: User) async throws -> Result<User, Error>
	func signUp(user: User) async throws -> Result<User, Error>
	func signOut() async throws -> Result<Bool, Error>
}

class FirebaseAuth: FirebaseAuthProtocol {
	private var auth: Auth {
		Auth.auth()
	}
	
	func getCurrentUser() -> User? {
		guard let user = auth.currentUser else { return nil }
		return User(id: user.uid,
								name: user.displayName ?? "",
								email: user.email ?? "",
								password: ""
		)
	}
	
	func signUp(user: User) async throws -> Result<User, Error> {
		do {
			guard let email = user.email, let password = user.password else { throw FirebaseError.invalidData }
			let authDataResult: AuthDataResult = try await auth.createUser(withEmail: email, password: password)
			let changeRequest = auth.currentUser?.createProfileChangeRequest()
			changeRequest?.displayName = user.name
			try await changeRequest?.commitChanges()
			return .success(User(id: authDataResult.user.uid,
													 name: user.name,
													 email: email,
													 password: password
													)
			)
		} catch {
			return .failure(FirebaseError.invalidURL)
		}
	}
	
	func signIn(user: User) async throws -> Result<User, Error>{
		do {
			guard let email = user.email, let password = user.password else { throw FirebaseError.invalidData }
			let authDataResult: AuthDataResult = try await auth.signIn(withEmail: email, password: password)
			return .success(User(id: authDataResult.user.uid,
													 name: user.name,
													 email: email,
													 password: password
													)
			)
		} catch {
			return .failure(FirebaseError.invalidURL)
		}
	}
	
	func signOut() async throws -> Result<Bool, Error> {
		do {
			try auth.signOut()
			return .success(true)
		} catch {
			return .failure(FirebaseError.invalidURL)
		}
	}
}
