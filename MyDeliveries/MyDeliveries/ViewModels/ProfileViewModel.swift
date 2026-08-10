//
//  ProfileViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//
import Foundation

protocol ProfileViewModelProtocol: AnyObject {
	func logout() async throws -> Bool
}

@Observable
class ProfileViewModel: ProfileViewModelProtocol {
	private var userServiceManager: UserServiceManager
	
	init(userServiceManager: UserServiceManager) {
		self.userServiceManager = userServiceManager
	}
	
	func logout() async throws -> Bool {
		let logoutSuccess = try await userServiceManager.signOut()
		return logoutSuccess
	}
}
