//
//  Errors.swift
//  GenericProductTracker
//
//  Created by Andres on 21/07/26.
//
import Foundation

enum NetworkError: Error, LocalizedError {
	case badURLResponse(underlyingError: Error)
	case missingConfig
	case urlBuildFailed
	case genericError
	
	var errorDescription: String? {
		switch self {
		case .badURLResponse(underlyingError: let error):
			return "Bad URL response: \(error.localizedDescription)"
		case .missingConfig:
			return "API configuration is missing."
		case .urlBuildFailed:
			return "Failed to build URL."
		case .genericError:
			return "An unknown error occurred."
		}
	}
}
