import SwiftUI

struct MainTabView: View {
	@Environment(UserData.self) var userData
	@State private var selectedTab: Int = 0
	
	var body: some View {
		TabView {
			ProductListingView(viewModel: ProductListingViewModel())
				.tabItem {
					Label(AppConstant.homeTab,
								systemImage: AppConstant.cartIcon)
				}
				.tag(0)
			
			TrackingView()
				.tabItem {
					Label(AppConstant.trackOrderTab,
								systemImage: AppConstant.locationIcon)
				}
				.tag(1)
			
			CheckoutView(viewModel: CheckoutViewModel())
				.tabItem {
					Label(AppConstant.paymentTab,
								systemImage: AppConstant.creditCardIcon)
				}
				.tag(2)
			
			ProfileView(
			)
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
