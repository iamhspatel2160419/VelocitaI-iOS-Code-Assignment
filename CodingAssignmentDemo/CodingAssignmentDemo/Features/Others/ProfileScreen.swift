//
//  ProfileScreen.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct ProfileScreen: View {
    @ObservedObject var coordinator: AppCoordinator
    @StateObject private var viewModel: HomeViewModel
    
    init(coordinator: AppCoordinator, userService: UserServiceProtocol) {
        self.coordinator = coordinator
        _viewModel = StateObject(wrappedValue: HomeViewModel(userService: userService))
    }
    
    var body: some View {
        VStack(spacing: 20) {
            if let user = viewModel.user {
                VStack(spacing: 16) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 64))
                        .foregroundColor(.blue)
                    
                    Text(user.name)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        InfoRow(label: "Username", value: user.username)
                        
                        InfoRow(label: "Email", value: user.email)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
                .padding(24)
                
                Spacer()
                
                Button(action: {
                    coordinator.logout()
                }) {
                    HStack {
                        Image(systemName: "arrow.backward")
                        Text("Logout")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(Color.red.opacity(0.1))
                .foregroundColor(.red)
                .cornerRadius(8)
                .padding(24)
            } else {
                VStack {
                    ProgressView()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onAppear {
                    Task {
                        await viewModel.fetchUserData()
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationTitle("Profile")
        .preferredColorScheme(nil)
    }
}
