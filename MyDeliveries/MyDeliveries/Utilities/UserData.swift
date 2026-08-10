//
//  UserData.swift
//  MyDeliveries
//
//  Created by Andres on 24/07/26.
//

import Foundation
import Combine

@Observable
class UserData {
	private let firebase: FirebaseAuth
	var user: User?
	var isUserLoggedIn: Bool {
		return user != nil
	}
	var objectWillChange: ObservableObjectPublisher
	
	init () {
		firebase = FirebaseAuth()
		objectWillChange = ObservableObjectPublisher()
	}
	
	func getCurrentUser() {
		guard let user = firebase.getCurrentUser() else { return }
		updateUser(user: user)
	}
	
	func updateUser(user: User) {
		self.user = user
		
		//objectWillChange.send()
	}
	
	func cleanUserSession() {
		user = nil
		//objectWillChange.send()
	}
}
