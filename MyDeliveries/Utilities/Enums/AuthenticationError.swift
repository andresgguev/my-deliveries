//
//  AuthenticationError.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//

enum AuthenticationError: Error {
	case invalidCredentials
	case userNotFound
	case invalidEmail
}
