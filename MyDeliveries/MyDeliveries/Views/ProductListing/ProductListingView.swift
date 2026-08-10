//
//  CartListView.swift
//  MyDeliveries
//
//  Created by Andres on 29/07/26.
//

import SwiftUI
import SwiftData

struct ProductListingView: View {
	@Environment(\.modelContext) private var modelContext
	@Query(sort: \CartProduct.dateAdded) private var cartProducts: [CartProduct]
	@Bindable var viewModel: ProductListingViewModel
	
	private enum Constants {
		static let buttonIconSize: (width: CGFloat, height: CGFloat) = (width: 35, height: 35)
	}
	
	init(viewModel: ProductListingViewModel) {
		self.viewModel = viewModel
	}
	
	var body: some View {
		GeometryReader { geo in
			Text(AppConstant.productListingViewString)
				.font(AppConstant.titleFont)
				.foregroundStyle(.black)
				.frame(width: geo.size.width, height: 30)
				.padding([.leading, .trailing, .top], 5)
			
			switch viewModel.viewState {
				case .fetching:
					ProgressView()
						.frame(width: geo.size.width, height: geo.size.height)
				case .success:
					ScrollView {
						LazyVStack(alignment: .leading) {
							ForEach(viewModel.products) { product in
								ProductCellView(
									product: product,
									cartProduct: getProductIfExistInTheCart(product: product)
								)
							}
						}
					}
					.padding(.top, 35)
					.padding(.bottom, 5)
				case .error:
					Text(AppConstant.emptyProductListingView)
					Spacer()
					Button {
						Task {
							do {
								try await viewModel.getProducts()
							}
						}
					} label: {
						HStack {
							Text(AppConstant.retryButtonTitle)
							Image(systemName: AppConstant.retryIcon)
						}
					}
					.frame(width: 100, height: 25)
					Spacer()
			}
		}.task {
			do {
				try await viewModel.getProducts()
			} catch {
				viewModel.viewState = .error(underlyingError: NetworkError.genericError)
			}
		}
	}
	
	private func getProductIfExistInTheCart(product: Product) -> CartProduct? {
		return cartProducts.first(where: { $0.id == product.id })
	}
}

#Preview {
	ProductListingView(viewModel: ProductListingViewModel())
}
