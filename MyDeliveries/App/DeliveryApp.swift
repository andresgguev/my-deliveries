import SwiftUI
import SwiftData
import FirebaseCore
import FirebaseFirestore
import FirebaseAuth

class AppDelegate: NSObject, UIApplicationDelegate {
	func application(_ application: UIApplication,
									 didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
		FirebaseApp.configure()
		
		return true
	}
}

@main
struct SwiftDeliveryApp: App {
	@UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
	@State private var userData: UserData = UserData()
	
	var body: some Scene {
		WindowGroup {
			ContentView()
				.environment(userData)
			
		}
		.modelContainer(for: CartProduct.self)
	}
}
