//
//  TrackingOrderServiceManager.swift
//  MyDeliveries
//
//  Created by Andres on 03/08/26.
//

import Foundation

protocol TrackingOrderServiceManagerProtocol {
	
}

class TrackingOrderServiceManager: TrackingOrderServiceManagerProtocol {
	private var firebaseAuth: FirebaseAuthProtocol?
	
	init(firebaseAuth: FirebaseAuthProtocol) {
		self.firebaseAuth = firebaseAuth
	}
}
