//
//  AuthenticationView.swift
//  MyDeliveries
//
//  Created by Andres on 23/07/26.
//

import SwiftUI

struct AuthenticationView: View {
	// MARK: Variables and Environment
	@Environment(UserData.self) private var userData
	private var viewModel = SignUpViewModel()
	
	// MARK: Body
	var body: some View {
		switch viewModel.signInViewStatus {
			case .signIn:
				// MARK: User login
				SignInView(viewModel: viewModel)
					.environment(userData)
			case .signUp:
				// MARK: User register
				SignUpView(viewModel: viewModel)
					.environment(userData)
		}
	}
}

#Preview {
	SignInView(viewModel: SignUpViewModel())
}
