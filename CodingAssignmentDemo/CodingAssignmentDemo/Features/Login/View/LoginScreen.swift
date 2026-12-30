//
//  LoginScreen.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct LoginScreen: View {
    @StateObject private var viewModel: LoginViewModel
    @ObservedObject var coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator, authService: AuthServiceProtocol) {
        self.coordinator = coordinator
        _viewModel = StateObject(wrappedValue: LoginViewModel(authService: authService))
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.white]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.blue)
                    
                    Text("FinanceHub")
                        .font(.system(size: 24, weight: .bold))
                    
                    Text("Secure Login")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(.bottom, 32)
                
                VStack(spacing: 16) {
                    TextField("Username", text: $viewModel.username)
                        .textContentType(.username)
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    
                    SecureField("Password", text: $viewModel.password)
                        .textContentType(.password)
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                Button(action: {
                    if viewModel.validateInput() {
                        Task {
                            await viewModel.login()
                            if viewModel.errorMessage == nil {
                                coordinator.showHomeFlow()
                            }
                        }
                    }
                }) {
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Login")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(viewModel.isFormValid ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(8)
                .disabled(!viewModel.isFormValid || viewModel.isLoading)
                
                VStack(spacing: 8) {
                    Text("Demo Credentials:")
                        .font(.caption)
                        .fontWeight(.semibold)
                    
                    Text("Username: testuser")
                        .font(.caption2)
                        .foregroundColor(.gray)
                    
                    Text("Password: Password123")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                
                Spacer()
            }
            .padding(24)
        }
        .preferredColorScheme(nil)
    }
}
