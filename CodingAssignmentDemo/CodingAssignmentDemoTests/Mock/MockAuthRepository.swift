//
//  MockAuthRepository.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

@testable import CodingAssignmentDemo

// MARK: - Mock AuthRepository

class MockAuthRepository: AuthRepositoryProtocol {
    let shouldSucceed: Bool
    
    init(shouldSucceed: Bool) {
        self.shouldSucceed = shouldSucceed
    }
    
    func authenticate(username: String, password: String) async throws {
        if !shouldSucceed {
            throw AuthError.invalidCredentials
        }
        
        guard username == "testuser" && password == "Password123" else {
            throw AuthError.invalidCredentials
        }
    }
    
    func logout() {}
}
