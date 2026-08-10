import SwiftUI

struct MainTabView: View {
	// MARK: Variables and Environment
	@Environment(UserData.self) var userData
	@State private var selectedTab: Int = 0
	
	// MARK: Body
	var body: some View {
		// MARK: TabView
		TabView {
			// MARK: Product Listing
			ProductListingView(viewModel: ProductListingViewModel())
				.tabItem {
					Label(AppConstant.homeTab,
								systemImage: AppConstant.cartIcon)
				}
				.tag(0)
			
			// MARK: Tracking order
			TrackingView(viewModel: TrackingViewModel())
				.tabItem {
					Label(AppConstant.trackOrderTab,
								systemImage: AppConstant.locationIcon)
				}
				.tag(1)
			
			// MARK: Checkout
			CheckoutView(viewModel: CheckoutViewModel())
				.tabItem {
					Label(AppConstant.paymentTab,
								systemImage: AppConstant.creditCardIcon)
				}
				.tag(2)
			
			// MARK: Profiles and Settings
			ProfileView(
				viewModel: ProfileViewModel(
					userServiceManager: UserServiceManager()))
			.tabItem {
				Label(AppConstant.profileTab,
							systemImage: AppConstant.userIcon)
			}
			.tag(3)
		}
		.tint(Color._orange._EA580C)
	}
}

#Preview {
	MainTabView()
}
