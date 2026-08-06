//
//  UserError.swift
//  MyDeliveries
//
//  Created by Andres on 24/07/26.
//

import Foundation

enum UserError: Error {
	case invalidEmail
	case invalidPassword
	case invalidData
	case userNotCreated
	case userNotFound
	case logout
}
