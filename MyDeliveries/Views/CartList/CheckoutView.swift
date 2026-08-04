//
//  CartListView.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import SwiftUI
import SwiftData

struct CheckoutView: View {
	// MARK: Variables
	@Environment(\.modelContext) private var modelContext
	@Query(sort: \CartProduct.dateAdded) private var cartProducts: [CartProduct]
	@State var viewModel: CheckoutViewModel
	private var totalPrice: Double {
		cartProducts.reduce(0) { sum, product in
			sum + (product.price * Double(product.quantity))
		}
	}
	
	// MARK: Init
	init(viewModel: CheckoutViewModel) {
		self.viewModel = viewModel
	}
	
	// MARK: Constants
	private struct Constants {
		static let boldFont: Font = .system(size: 14, weight: .bold)
		static let regularFont: Font = .system(size: 12, weight: .regular)
		static let titleFont: Font = .system(size: 20, weight: .bold)
		static let buttonFont: Font = .system(size: 18, weight: .bold)
		static let cornerRadius: CGFloat = 8
	}
	
	// MARK: Body
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			// MARK: Title
			Text(AppConstant.cartViewString)
				.font(Constants.titleFont)
				.padding(.horizontal)
				.padding(.top, 24)
			
			// MARK: Products in the cart
			ScrollView {
				LazyVStack(spacing: 5) {
					if cartProducts.isEmpty {
						Spacer()
						Text(AppConstant.emptyCartView)
							.padding()
						Spacer()
					} else {
						ForEach(cartProducts) { cartProduct in
							CheckoutCellView(product: cartProduct)
						}
						.padding(.horizontal)
					}
				}
			}
			// MARK: Total
			VStack(spacing: 16) {
				HStack {
					Text(AppConstant.totalString)
						.font(Constants.boldFont)
					Spacer()
					Text(totalPrice.getPriceFormatted())
						.font(Constants.titleFont)
						.foregroundColor(Color._orange._f97316)
				}
				.padding()
				.background(Color.white)
				.cornerRadius(Constants.cornerRadius)
			}
			.padding(.horizontal)
			
			// MARK: Payment button
			Button(action: {
				// TODO
			}) {
				Text(AppConstant.paymentButtonString)
					.font(Constants.buttonFont)
					.foregroundColor(.white)
					.frame(maxWidth: .infinity)
					.frame(height: 35)
					.background(Color.orange)
					.cornerRadius(Constants.cornerRadius)
					.padding()
			}
			.padding([.leading, .trailing, .bottom], 5)
		}
	}
}
#Preview {
	ZStack {
		Color._black._374151
		CheckoutView(viewModel: CheckoutViewModel())
	}
}
