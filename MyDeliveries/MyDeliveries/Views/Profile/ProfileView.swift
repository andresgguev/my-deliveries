//
//  ProfileView.swift
//  MyDeliveries
//
//  Created by Andres on 27/07/26.
//

import SwiftUI

enum ProfileRoute: Hashable {
	case orderHistory
	case addressList
	case paymentMethods
	case settings
	case faq
}

struct ProfileView: View {
	// MARK: Enviroment
	@Environment(UserData.self) private var userData
	
	// MARK: Variables
	@State private var navigationPath = NavigationPath()
	@State var viewModel: ProfileViewModel
	
	init(viewModel: ProfileViewModel) {
		self.viewModel = viewModel
	}
	
	var body: some View {
		NavigationStack(path: $navigationPath) {
			ScrollView {
				VStack(spacing: 24) {
					// MARK: User avatar
					VStack(spacing: 12) {
						Circle()
							.fill(Color(red: 250/255, green: 232/255, blue: 224/255))
							.frame(width: 80, height: 80)
							.overlay(
								Text(userData.user?.name?.getInitialsOfTheName() ?? "")
									.font(.system(size: 26, weight: .semibold))
									.foregroundColor(Color(red: 40/255, green: 40/255, blue: 40/255))
							)
						
						VStack(spacing: 4) {
							Text(userData.user?.name ?? "")
								.font(.system(size: 20, weight: .bold))
								.foregroundColor(Color(red: 20/255, green: 24/255, blue: 40/255))
							
							Text(userData.user?.email ?? "")
								.font(.system(size: 14))
								.foregroundColor(.gray)
						}
					}
					.padding(.top, 20)
					
					// Menu Options List
					VStack(spacing: 0) {
						ProfileMenuRow(
							icon: AppConstant.orderHistoryIcon,
							title: AppConstant.orderHistoryString,
							value: ProfileRoute.orderHistory
						)
						Divider().padding(.leading, 44)
						
						ProfileMenuRow(
							icon: AppConstant.addressIcon,
							title: AppConstant.addressString,
							value: ProfileRoute.addressList
						)
						Divider().padding(.leading, 44)
						
						ProfileMenuRow(
							icon: AppConstant.paymentMethodIcon,
							title: AppConstant.paymentMethodsString,
							value: ProfileRoute.paymentMethods
						)
						Divider().padding(.leading, 44)
						
						ProfileMenuRow(
							icon: AppConstant.settingsIcon,
							title: AppConstant.settingsString,
							value: ProfileRoute.settings
						)
						Divider().padding(.leading, 44)
						
						ProfileMenuRow(
							icon: AppConstant.faqIcon,
							title: AppConstant.faqString,
							value: ProfileRoute.faq
						)
					}
					.padding(.horizontal)
					
					Spacer(minLength: 40)
					
					// MARK: Logout button
					Button(action: {
						Task {
							do {
								if try await viewModel.logout() {
									userData.cleanUserSession()
								}
							}
						}
					}) {
						Text(AppConstant.logoutString)
							.font(.system(size: 16, weight: .medium))
							.foregroundColor(.red)
					}
					.padding(.bottom, 20)
				}
			}
			// MARK: Navigation Views
			.navigationDestination(for: ProfileRoute.self) { route in
				switch route {
					case .orderHistory:
						OrderHistoryView()
					case .addressList:
						AddressListView()
					case .paymentMethods:
						PaymentMethodsView()
					case .settings:
						SettingsView()
					case .faq:
						FAQView()
				}
			}
			.navigationBarTitleDisplayMode(.inline)
		}
	}
}

// MARK: - Reusable Menu Row Component
struct ProfileMenuRow: View {
	let icon: String
	let title: String
	let value: ProfileRoute
	
	var body: some View {
		NavigationLink(value: value) {
			HStack(spacing: 16) {
				Image(systemName: icon)
					.font(.system(size: 18))
					.foregroundColor(.gray)
					.frame(width: 24)
				
				Text(title)
					.font(.system(size: 16))
					.foregroundColor(Color(red: 20/255, green: 24/255, blue: 40/255))
				
				Spacer()
				
				Image(systemName: "chevron.right")
					.font(.system(size: 14, weight: .semibold))
					.foregroundColor(Color.gray.opacity(0.6))
			}
			.padding(.vertical, 16)
		}
		.buttonStyle(.plain)
	}
}
