//
//  FAQView.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import SwiftUI

// MARK: - FAQ Model
struct FAQItem: Identifiable {
	let id = UUID()
	let question: String
	let answer: String
	var isExpanded: Bool = false
}

// MARK: - Main FAQ View
struct FAQView: View {
	// Sample FAQ data
	@State private var faqItems: [FAQItem] = [
		FAQItem(
			question: "How long does delivery usually take?",
			answer: "Delivery typically takes between 25 to 45 minutes depending on your distance from the restaurant and current traffic conditions."
		),
		FAQItem(
			question: "Can I modify my order after placing it?",
			answer: "You can modify or cancel your order within the first 5 minutes of placing it. After that, the restaurant begins preparing your food and changes can no longer be made."
		),
		FAQItem(
			question: "What payment methods do you accept?",
			answer: "We accept all major credit and debit cards (Visa, Mastercard, American Express), Apple Pay, and cash on delivery."
		),
		FAQItem(
			question: "How do I track my delivery status?",
			answer: "Once your order is confirmed, you can track your driver's real-time position on the map directly from the Order Tracking screen in the app."
		),
		FAQItem(
			question: "What should I do if my food arrives cold or damaged?",
			answer: "We're sorry! Please take a photo of the item and reach out to our 24/7 support team through the Help section for an immediate refund or redelivery."
		)
	]
	
	// Theme Colors
	private let activeColor = Color.orange
	private let titleColor = Color(red: 20/255, green: 24/255, blue: 40/255)
	private let answerTextColor = Color.gray.opacity(0.9)
	private let backgroundColor = Color(red: 248/255, green: 249/255, blue: 251/255)
	private let cardBackgroundColor = Color.white
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 20) {
				
				// Header Title Section
				VStack(alignment: .leading, spacing: 6) {
					Text("Frequently Asked Questions")
						.font(.system(size: 24, weight: .bold))
						.foregroundColor(titleColor)
					
					Text("How can we help you today?")
						.font(.system(size: 15))
						.foregroundColor(.gray)
				}
				.padding(.top, 10)
				
				// FAQ Accordion Cards
				LazyVStack(spacing: 12) {
					ForEach($faqItems) { $item in
						FAQCardRow(
							item: $item,
							activeColor: activeColor,
							titleColor: titleColor,
							answerTextColor: answerTextColor,
							cardBackgroundColor: cardBackgroundColor
						)
					}
				}
			}
			.padding(20)
		}
		.background(backgroundColor.edgesIgnoringSafeArea(.all))
	}
}

// MARK: - FAQ Card Row Component
struct FAQCardRow: View {
	@Binding var item: FAQItem
	
	let activeColor: Color
	let titleColor: Color
	let answerTextColor: Color
	let cardBackgroundColor: Color
	
	var body: some View {
		VStack(alignment: .leading, spacing: 0) {
			
			// Question Header (Tappable Area)
			Button(action: {
				withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
					item.isExpanded.toggle()
				}
			}) {
				HStack(alignment: .center, spacing: 12) {
					Text(item.question)
						.font(.system(size: 16, weight: .semibold))
						.foregroundColor(item.isExpanded ? activeColor : titleColor)
						.multilineTextAlignment(.leading)
					
					Spacer()
					
					// Chevron Indicator
					Image(systemName: "chevron.down")
						.font(.system(size: 14, weight: .bold))
						.foregroundColor(item.isExpanded ? activeColor : .gray)
						.rotationEffect(.degrees(item.isExpanded ? 180 : 0))
				}
				.padding(20)
			}
			.buttonStyle(.plain)
			
			// Expandable Answer Section
			if item.isExpanded {
				VStack(alignment: .leading) {
					Divider()
						.padding(.horizontal, 20)
						.opacity(0.6)
					
					Text(item.answer)
						.font(.system(size: 14, weight: .regular))
						.foregroundColor(answerTextColor)
						.lineSpacing(4)
						.padding(20)
				}
				.transition(.opacity.combined(with: .move(edge: .top)))
			}
		}
		.background(cardBackgroundColor)
		.cornerRadius(16)
		.shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 3)
	}
}

// MARK: - Preview
struct FAQView_Previews: PreviewProvider {
	static var previews: some View {
		FAQView()
	}
}
