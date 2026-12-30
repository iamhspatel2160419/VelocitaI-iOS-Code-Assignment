//
//  AppDependencies.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class AppDependencies {
    
    // MARK: - Network Layer
    let httpClient: HTTPClientProtocol
    
    // MARK: - Repository Layer (Data Access)
    let userRepository: UserRepositoryProtocol
    let accountRepository: AccountRepositoryProtocol
    let authRepository: AuthRepositoryProtocol
    
    // MARK: - Use Case Layer (Business Logic)
    let fetchUsersUseCase: FetchUsersUseCaseProtocol
    let fetchAccountsUseCase: FetchAccountsUseCaseProtocol
    let loginUseCase: LoginUseCaseProtocol
    let logoutUseCase: LogoutUseCaseProtocol
    
    // MARK: - Service Layer (High-Level APIs)
    let userService: UserServiceProtocol
    let authService: AuthServiceProtocol
    
    // MARK: - Initialization
    init(
        httpClient: HTTPClientProtocol = NetworkService()
    ) {
        self.httpClient = httpClient
        
        // Initialize Repositories
        self.userRepository = UserRepository(httpClient: httpClient)
        self.accountRepository = AccountRepository()
        self.authRepository = AuthRepository()
        
        // Initialize Use Cases
        self.fetchUsersUseCase = FetchUsersUseCase(userRepository: userRepository)
        self.fetchAccountsUseCase = FetchAccountsUseCase(accountRepository: accountRepository)
        self.loginUseCase = LoginUseCase(authRepository: authRepository)
        self.logoutUseCase = LogoutUseCase(authRepository: authRepository)
        
        // Initialize Services
        self.userService = UserService(
            fetchUsersUseCase: fetchUsersUseCase,
            fetchAccountsUseCase: fetchAccountsUseCase
        )
        
        self.authService = AuthService(
            loginUseCase: loginUseCase,
            logoutUseCase: logoutUseCase,
            authRepository: authRepository
        )
    }
}
