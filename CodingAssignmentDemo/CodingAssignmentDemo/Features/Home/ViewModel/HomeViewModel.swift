//
//  HomeViewModel.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var user: User?
    @Published var accounts: [Account] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let userService: UserServiceProtocol
    
    init(userService: UserServiceProtocol) {
        self.userService = userService
        self.accounts = userService.getMockAccounts()
    }
    
    func fetchUserData() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let users = try await userService.fetchUsers()
            self.user = users.first
        } catch let error as UserError {
            errorMessage = error.localizedDescription
        } catch {
            errorMessage = "Failed to fetch user data"
        }
        
        isLoading = false
    }
    
    func refreshData() async {
        await fetchUserData()
    }
}
