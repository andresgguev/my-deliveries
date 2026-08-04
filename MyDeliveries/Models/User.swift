//
//  User.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//
import Foundation

class User: Identifiable, EDS {
	let id: String?
	let name: String?
	let email: String?
	let password: String?
	let profilePhotoURL: String?
	
	init(id: String? = nil,
			 name: String? = nil,
			 email: String?,
			 password: String? = nil,
			 profilePhotoURL: String? = nil) {
		self.id = id
		self.name = name
		self.email = email
		self.password = password
		self.profilePhotoURL = profilePhotoURL
	}
	
	func getProfilePhotoURL() -> URL? {
		guard let profilePhotoURL else { return nil }
		return URL(string: profilePhotoURL)
	}
}
