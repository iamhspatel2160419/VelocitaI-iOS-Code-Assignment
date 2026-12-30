//
//  AuthService.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class AuthService: AuthServiceProtocol {
    private let loginUseCase: LoginUseCaseProtocol
    private let logoutUseCase: LogoutUseCaseProtocol
    private let authRepository: AuthRepositoryProtocol
    
    init(
        loginUseCase: LoginUseCaseProtocol,
        logoutUseCase: LogoutUseCaseProtocol,
        authRepository: AuthRepositoryProtocol
    ) {
        self.loginUseCase = loginUseCase
        self.logoutUseCase = logoutUseCase
        self.authRepository = authRepository
    }
    
    func login(username: String, password: String) async throws {
        try await loginUseCase.execute(username: username, password: password)
    }
    
    func logout() {
        logoutUseCase.execute()
    }
    
    func isValidCredentials(username: String, password: String) -> Bool {
        username == "testuser" && password == "Password123"
    }
}
