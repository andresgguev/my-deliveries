//
//  CartListView.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import SwiftUI
import SwiftData

struct CheckoutView: View {
	// MARK: Variables and Environment
	@Environment(\.modelContext) private var modelContext
	@Environment(UserData.self) private var userData
	@Query(sort: \CartProduct.dateAdded) private var cartProducts: [CartProduct]
	@State var viewModel: CheckoutViewModelProtocol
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
				Task {
					if await viewModel.createOrder(order: getOrderToCreate()) {
						deleteProductsFromCart()
					}
				}
			}) {
				Text(AppConstant.paymentButtonTitle)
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
	
	private func getOrderToCreate() -> Order {
		return Order(id: UUID().uuidString,
								 orderNumber: "\(userData.user?.name?.getInitialsOfTheName() ?? "") - \(Int.random(in: 1000000000...9999999999))",
								 orderStatus: .pendingToConfirm,
								 totalPrice: totalPrice,
								 products: getProductsInTheCart(),
								 storeLocation: .init(latitude: 19.4326, longitude: -99.1332),
								 destinationLocation: .init(latitude: 19.4200, longitude: -99.1500)
		)
	}
	
	private func getProductsInTheCart() -> [Product] {
		var products: [Product] = []
		products = cartProducts.map({ cartProduct in
			return Product(id: cartProduct.id,
										 name: cartProduct.name,
										 description: "",
										 price: cartProduct.price,
										 category: "",
										 rating: 0.0,
										 imageURL: cartProduct.imageURL ?? "",
										 quantity: cartProduct.quantity)
		})
		return products
	}
	
	private func deleteProductsFromCart() {
		let cartManager = CartManager(context: modelContext)
		cartManager.clearCart()
	}
}
#Preview {
	ZStack {
		Color._black._374151
		CheckoutView(viewModel: CheckoutViewModel())
	}
}
