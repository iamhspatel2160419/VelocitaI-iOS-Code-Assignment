//
//  AuthRepository.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class AuthRepository: AuthRepositoryProtocol {
    private let validUsername = "testuser"
    private let validPassword = "Password123"
    
    func authenticate(username: String, password: String) async throws {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 500_000_000)
        
        guard isValidCredentials(username: username, password: password) else {
            throw AuthError.invalidCredentials
        }
    }
    
    func logout() {
        // Clear any cached session
    }
    
    private func isValidCredentials(username: String, password: String) -> Bool {
        username == validUsername && password == validPassword
    }
}
