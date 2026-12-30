//
//  HomeScreen.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct HomeScreen: View {
    @StateObject private var viewModel: HomeViewModel
    
    init(userService: UserServiceProtocol) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(userService: userService))
    }
    
    var body: some View {
        VStack(spacing: 0) {
            if viewModel.isLoading {
                VStack {
                    ProgressView()
                    Text("Loading account information...")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.top, 8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let error = viewModel.errorMessage {
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.orange)
                    
                    Text("Error")
                        .font(.headline)
                    
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        Task {
                            await viewModel.refreshData()
                        }
                    }) {
                        Text("Retry")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                }
                .padding(24)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let user = viewModel.user {
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Text("Welcome back!")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            Text(user.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("@\(user.username)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Accounts")
                                .font(.headline)
                                .padding(.horizontal, 16)
                            
                            ForEach(viewModel.accounts) { account in
                                AccountCard(account: account, onTap: {
                                    // Handle account tap
                                })
                            }
                        }
                        .padding(.vertical, 8)
                        
                        Divider()
                            .padding(.vertical, 8)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Contact Information")
                                .font(.headline)
                            
                            HStack {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(.blue)
                                    .frame(width: 24)
                                
                                Text(user.email)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }
                    .padding(16)
                }
                .refreshable {
                    await viewModel.refreshData()
                }
                .preferredColorScheme(nil)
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
        .navigationTitle("Home")
        .preferredColorScheme(nil)
    }
}

#Preview {
    let dependencies = AppDependencies()
    HomeScreen(userService: dependencies.userService)
}
