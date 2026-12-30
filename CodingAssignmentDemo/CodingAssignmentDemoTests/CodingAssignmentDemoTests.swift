//
//  CodingAssignmentDemoTests.swift
//  CodingAssignmentDemoTests
//
//  Created by Hardik Patel on 30/12/26.
//

import XCTest
@testable import CodingAssignmentDemo

// MARK: - Unit Tests
final class CodingAssignmentDemoTests: XCTestCase {
    
    // TEST 1: Login Validation
    // Tests that login succeeds with valid credentials and fails with invalid ones
    
    @MainActor
    func testLoginValidationWithValidCredentials() async {
        // Arrange
        let mockAuthRepository = MockAuthRepository(shouldSucceed: true)
        let loginUseCase = LoginUseCase(authRepository: mockAuthRepository)
        
        // Act & Assert
        do {
            try await loginUseCase.execute(username: "testuser", password: "Password123")
            XCTAssertTrue(true, "✅ Login validation: Valid credentials accepted")
        } catch {
            XCTFail("Login should succeed with valid credentials. Error: \(error)")
        }
    }
    
    @MainActor
    func testLoginValidationWithInvalidCredentials() async {
        // Arrange
        let mockAuthRepository = MockAuthRepository(shouldSucceed: true)
        let loginUseCase = LoginUseCase(authRepository: mockAuthRepository)
        
        // Act & Assert
        do {
            try await loginUseCase.execute(username: "wronguser", password: "wrongpass")
            XCTFail("Login should fail with invalid credentials")
        } catch let error as AuthError {
            XCTAssertEqual(error, AuthError.invalidCredentials)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    // TEST 2: Customer/User Retrieval
    // Tests that user retrieval succeeds with mocked API and fails appropriately
    
    @MainActor
    func testUserRetrievalSuccess() async {
        // Arrange
        let mockNetworkService = MockNetworkService(shouldSucceed: true)
        let userRepository = UserRepository(httpClient: mockNetworkService)
        let fetchUsersUseCase = FetchUsersUseCase(userRepository: userRepository)
        
        // Act
        do {
            let users = try await fetchUsersUseCase.execute()
            
            // Assert
            XCTAssertEqual(users.count, 2, "Should return 2 users")
            XCTAssertEqual(users[0].name, "John Doe", "First user name should match")
            XCTAssertEqual(users[1].email, "jane@example.com", "Second user email should match")
        } catch {
            XCTFail("User retrieval should succeed. Error: \(error)")
        }
    }
    
    @MainActor
    func testUserRetrievalFailure() async {
        // Arrange
        let mockNetworkService = MockNetworkService(shouldSucceed: false)
        let userRepository = UserRepository(httpClient: mockNetworkService)
        let fetchUsersUseCase = FetchUsersUseCase(userRepository: userRepository)
        
        // Act & Assert
        do {
            _ = try await fetchUsersUseCase.execute()
            XCTFail("User retrieval should fail when network fails")
        } catch let error as UserError {
            XCTAssertEqual(error, UserError.networkError)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}



