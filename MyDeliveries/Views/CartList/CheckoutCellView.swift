//
//  CartListCellView.swift
//  MyDeliveries
//
//  Created by Andres on 30/07/26.
//

import SwiftUI
import SwiftData

struct CheckoutCellView: View {
	@Environment(\.modelContext) private var modelContext
	@Bindable var product: CartProduct
	
	var body: some View {
		HStack {
			VStack(alignment: .leading, spacing: 4) {
				Text(product.name)
					.font(.system(size: 16, weight: .semibold))
					.foregroundColor(.black)
				Text("\(product.price.getPriceFormatted()) × \(product.quantity)")
					.font(.system(size: 14))
					.foregroundColor(.gray)
			}
			
			Spacer()
			
			HStack(spacing: 12) {
				Button(action: {
					if product.quantity >= 1 {
						product.quantity -= 1
					} else {
						modelContext.delete(product)
					}
				}) {
					Text(AppConstant.minusButtonString)
						.font(AppConstant.buttonFontMedium)
						.foregroundColor(.black)
						.frame(width: 32, height: 32)
						.background(Color(red: 0.93, green: 0.93, blue: 0.95))
						.clipShape(Circle())
				}
				
				Text("\(product.quantity)")
					.font(AppConstant.buttonFontBold)
					.frame(minWidth: 16)
				
				Button(action: {
					product.quantity += 1
				}) {
					Text(AppConstant.plusButtonString)
						.font(AppConstant.buttonFontMedium)
						.foregroundColor(.orange)
						.frame(width: 32, height: 32)
						.background(Color.orange.opacity(0.15))
						.clipShape(Circle())
				}
			}
		}
		.padding()
		.background(Color.white)
		.cornerRadius(8)
	}
}

#Preview {
	CheckoutCellView(product: CartProduct(name: "", price: 120))
}
