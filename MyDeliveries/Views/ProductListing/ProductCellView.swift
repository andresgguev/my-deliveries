//
//  CartListCell.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import SwiftUI
import SwiftData

struct ProductCellView: View {
	@Environment(\.modelContext) private var modelContext
	@State var product: Product
	@State var cartProduct: CartProduct? = nil
	let url: URL?
	@State private var image: UIImage?
	@State private var isLoading = false
	@State private var isError = false
	
	private enum Constants {
		static let cornerRadius: CGFloat = 8
		static let buttonHeight: CGFloat = 35
		static let imageHeight: CGFloat = 110
		static let buttonBackground: Color = Color._orange._f97316
		static let iconFont: Font = .system(size: 16, weight: .bold)
		static let buttonIconSize: (width: CGFloat, height: CGFloat) = (width: 35, height: 35)
	}
	
	init(product: Product,
			 cartProduct: CartProduct?) {
		self.product = product
		self.cartProduct = cartProduct
		self.url = URL(string: product.imageURL)
	}
	
	var body: some View {
		VStack(alignment: .leading, spacing: 5) {
			// MARK: Product Image
			if let image {
				Image(uiImage: image)
					.resizable()
					.scaledToFill()
					.frame(height: Constants.imageHeight)
					.clipped()
			} else if isLoading {
				ProgressView()
			} else if isError {
				Image(systemName: "photo.badge.exclamationmark")
					.foregroundColor(.gray)
			} else {
				Color.gray.opacity(0.1)
			}
			
			// MARK: Product
			VStack(alignment: .leading, spacing: 5) {
				Text(product.name)
					.font(AppConstant.subtitleFont)
				Text(product.description)
					.font(AppConstant.descriptionFont)
				Text(product.price.getPriceFormatted())
					.font(AppConstant.subtitleFont)
			}
			.padding([.leading, .trailing], 5)
			
			// MARK: Buttons
			// Less quantity plus button [-  Quantity  +]
			HStack {
				// Less button
				if let cartProduct {
					Button(action: {
						withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
							updateQuantity(quantity: cartProduct.quantity - 1)
						}
					}) {
						Image(systemName: AppConstant.minusIcon)
							.font(Constants.iconFont)
							.foregroundColor(.white)
							.frame(width: Constants.buttonIconSize.width,
										 height: Constants.buttonIconSize.height)
					}
				}
				
				Spacer()
				
				if let cartProduct {
					// Quantity counter
					Text("\(cartProduct.quantity)")
						.font(AppConstant.buttonFontBold)
						.foregroundColor(.white)
						.id("quantity_\(cartProduct.quantity)")
						.transition(.scale)
				} else {
					// Add
					Button {
						addToCart()
					} label: {
						Text(AppConstant.addButtonString)
							.font(AppConstant.buttonFontBold)
							.foregroundColor(.white)
							.frame(maxWidth: .infinity)
							.frame(height: Constants.buttonHeight)
							.background(Constants.buttonBackground)
							.cornerRadius(Constants.cornerRadius)
					}
				}
				
				Spacer()
				
				// Plus button
				if let cartProduct {
					Button(action: {
						withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
							updateQuantity(quantity: cartProduct.quantity + 1)
						}
					}) {
						Image(systemName: AppConstant.plusIcon)
							.font(Constants.iconFont)
							.foregroundColor(Color._orange._FFF7ED)
							.frame(width: Constants.buttonIconSize.width,
										 height: Constants.buttonIconSize.height)
					}
				}
			}
			.background(Constants.buttonBackground)
			.cornerRadius(Constants.cornerRadius)
			.padding([.bottom, .trailing, .leading], 5)
		}
		.task(id: url) {
			await loadImage()
		}
		.background(.white)
		.cornerRadius(Constants.cornerRadius)
	}
	
	// MARK: Model logic
	private func addToCart() {
		let cartManager = CartManager(context: modelContext)
		let savedProduct = cartManager.addProduct(product: product)
		self.cartProduct = savedProduct
	}
	
	private func updateQuantity(quantity: Int) {
		let cartManager = CartManager(context: modelContext)
		guard let cartProduct else { return }
		self.cartProduct?.quantity = quantity
		cartManager.updateQuantity(cartProduct, quantity: quantity)
		if cartProduct.quantity < 1 {
			self.cartProduct = nil
		}
	}
	
	// MARK: Image dowload
	private func loadImage() async {
		guard let url = url else { return }
		
		/*if let cachedImage = ImageCache.shared.get(for: url) {
			self.image = cachedImage
			return
		}*/
		
		isLoading = true
		isError = false
		
		do {
			let (data, response) = try await URLSession.shared.data(from: url)
			
			guard let httpResponse = response as? HTTPURLResponse,
							httpResponse.statusCode == 200,
						let downloadedImage = UIImage(data: data) else {
				throw URLError(.badServerResponse)
			}
			
			ImageCache.shared.set(downloadedImage, for: url)
			
			withAnimation(.easeInOut(duration: 0.2)) {
				self.image = downloadedImage
			}
		} catch {
			if !Task.isCancelled {
				self.isError = true
			}
		}
		
		self.isLoading = false
	}
}

#Preview {
	ZStack {
		Color._black._374151
		ProductCellView(product: Product.getProductToTest(),
										cartProduct: nil)
	}
	.ignoresSafeArea()
}
