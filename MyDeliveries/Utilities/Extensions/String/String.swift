//
//  String.swift
//  GenericProductTracker
//
//  Created by Andres on 21/07/26.
//

extension String {
	func getInitialsOfTheName() -> String {
		let splitedName = self.split(separator: " ")
		return "\(splitedName.first?.first ?? " ")\(splitedName.last?.first ?? " ")"
	}
}
