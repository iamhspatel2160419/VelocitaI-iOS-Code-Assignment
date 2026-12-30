//
//  MockNetworkService.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

@testable import CodingAssignmentDemo

// MARK: - Mock NetworkService

class MockNetworkService: HTTPClientProtocol {
    let shouldSucceed: Bool
    
    init(shouldSucceed: Bool) {
        self.shouldSucceed = shouldSucceed
    }
    
    func fetchArray<T: Decodable>(_ endpoint: String, as type: T.Type) async throws -> [T] {
        if !shouldSucceed {
            throw UserError.networkError
        }
        
        let mockUsers: [User] = [
            User(id: 1, name: "John Doe", username: "johndoe", email: "john@example.com"),
            User(id: 2, name: "Jane Smith", username: "janesmith", email: "jane@example.com")
        ]
        return mockUsers as! [T]
    }
    
    func loadArrayFromJSON<T: Decodable>(filename: String, as type: T.Type) throws -> [T] {
        if !shouldSucceed {
            throw UserError.networkError
        }
        
        let mockUsers: [User] = [
            User(id: 1, name: "John Doe", username: "johndoe", email: "john@example.com"),
            User(id: 2, name: "Jane Smith", username: "janesmith", email: "jane@example.com")
        ]
        return mockUsers as! [T]
    }
}
