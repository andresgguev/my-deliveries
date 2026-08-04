//
//  AuthenticationView.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//

import SwiftUI

struct AuthenticationView: View {
	@Environment(UserData.self) private var userData
	private var viewModel = SignUpViewModel()
	
	var body: some View {
		switch viewModel.signInViewStatus {
			case .signIn:
				SignInView(viewModel: viewModel)
					.environment(userData)
			case .signUp:
				SignUpView(viewModel: viewModel)
					.environment(userData)
		}
	}
}

#Preview {
	SignInView(viewModel: SignUpViewModel())
}
