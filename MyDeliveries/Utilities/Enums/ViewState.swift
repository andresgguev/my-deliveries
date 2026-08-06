//
//  ViewState.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//

enum ViewState {
	case fetching
	case success
	case error(underlyingError: Error)
}
