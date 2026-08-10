//
//  AddressListView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

enum AddressListRoute: Hashable {
	case new
	case detail(Address)
}

struct AddressListView: View {
	@State private var addresses: [Address] = []
	
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	
	var body: some View {
		VStack {
			ScrollView {
				LazyVStack(spacing: 12) {
					ForEach(addresses) { address in
						NavigationLink(value: AddressListRoute.detail(address), label: {
							AddressCellView(address: address)
						})
					}
				}
				.padding(20)
			}
			.navigationDestination(for: AddressListRoute.self) { addressType in
				switch addressType {
					case .detail(let addressItem):
						AddressFormView(addressToEdit: addressItem) { _ in
							
						}
					case .new:
						AddressFormView { _ in
							
						}
				}
			}
			
			
			NavigationLink(value: AddressListRoute.new, label: {
				HStack {
					Image(systemName: AppConstant
						.plusIcon)
					Text(AppConstant.addNewAddressButtonTitle)
				}
				.font(.system(size: 16, weight: .bold))
				.foregroundColor(.white)
				.frame(maxWidth: .infinity)
				.padding(.vertical, 16)
				.background(activeColor)
				.cornerRadius(12)
			})
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
		.navigationTitle(AppConstant.addressListNavigationTitleString)
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
    AddressListView()
}
