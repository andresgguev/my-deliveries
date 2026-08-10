//
//  AddressViewModel.swift
//  MyDeliveries
//
//  Created by Andres on 05/08/26.
//

import Foundation

// MARK: Protocol
protocol AddressViewModelProtocol {
	// MARK: Variables
	var address: [Address]	{ get set }
	// MARK: Functions
	func getAddress()
}

// MARK: View Model
class AddressViewModel: AddressViewModelProtocol {
	// MARK: Variables
	private var serviceManager: AddressRepositoryProtocol?
	var address: [Address] = []
	
	init(serviceManager: AdddressRepository) {
		self.serviceManager = serviceManager
	}
	
	func getAddress() {
		
	}
}
