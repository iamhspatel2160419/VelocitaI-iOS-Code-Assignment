//
//  UserRepository.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class UserRepository: UserRepositoryProtocol {
    private let httpClient: HTTPClientProtocol
    
    init(httpClient: HTTPClientProtocol) {
        self.httpClient = httpClient
    }
    
    func getUsers() async throws -> [User] {
        try await httpClient.fetchArray("users", as: User.self)
    }
    
    func getUserByID(_ id: Int) async throws -> User? {
        let users = try await getUsers()
        return users.first(where: { $0.id == id })
    }
}
