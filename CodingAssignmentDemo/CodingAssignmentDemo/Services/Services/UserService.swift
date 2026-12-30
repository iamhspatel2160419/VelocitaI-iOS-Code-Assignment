//
//  UserService.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class UserService: UserServiceProtocol {
    private let fetchUsersUseCase: FetchUsersUseCaseProtocol
    private let fetchAccountsUseCase: FetchAccountsUseCaseProtocol
    
    init(
        fetchUsersUseCase: FetchUsersUseCaseProtocol,
        fetchAccountsUseCase: FetchAccountsUseCaseProtocol
    ) {
        self.fetchUsersUseCase = fetchUsersUseCase
        self.fetchAccountsUseCase = fetchAccountsUseCase
    }
    
    func fetchUsers() async throws -> [User] {
        try await fetchUsersUseCase.execute()
    }
    
    func getMockAccounts() -> [Account] {
        fetchAccountsUseCase.execute()
    }
}
