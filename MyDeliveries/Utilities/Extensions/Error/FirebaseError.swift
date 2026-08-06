//
//  FirebaseError.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//

enum FirebaseError: Error {
	case invalidURL
	case invalidData
	
	var errorDescription: String {
		switch self {
			case .invalidURL:
				return "Invalid URL"
			case .invalidData:
				return "Invalid Data"
		}
	}
}

enum FirebaseErrorDB: Error {
	case invalidData
	case invalidDataType
	case invalidDataKey
	case decodingFailed(underlyingError: String)
}
