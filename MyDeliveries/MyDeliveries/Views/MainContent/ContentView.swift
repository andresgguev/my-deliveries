//
//  ContentView.swift
//  GenericProductTracker
//
//  Created by Andres on 21/07/26.
//

import SwiftUI

struct ContentView: View {
	@Environment(UserData.self) private var userData
	
	var body: some View {
		ZStack {
			if userData.user == nil {
				AuthenticationView()
			} else {
				MainTabView()
			}
		}
		.task {
			userData.getCurrentUser()
		}
	}
}

#Preview {
	ContentView()
		.environment(UserData())
}
