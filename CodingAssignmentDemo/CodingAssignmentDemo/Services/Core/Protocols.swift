//
//  Protocols.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

// MARK: - Network Layer Protocols
protocol HTTPClientProtocol {
    func fetchArray<T: Decodable>(_ endpoint: String, as type: T.Type) async throws -> [T]
    func loadArrayFromJSON<T: Decodable>(filename: String, as type: T.Type) throws -> [T]
}

protocol DataSourceProtocol {
    associatedtype T
    func fetch() async throws -> [T]
    func fetchLocal() -> [T]
}

// MARK: - User Domain Protocols
protocol UserRepositoryProtocol {
    func getUsers() async throws -> [User]
    func getUserByID(_ id: Int) async throws -> User?
}

protocol AccountRepositoryProtocol {
    func getAccounts() -> [Account]
}

// MARK: - Auth Domain Protocols
protocol AuthRepositoryProtocol {
    func authenticate(username: String, password: String) async throws
    func logout()
}

// MARK: - Use Case Protocols (Business Logic)
protocol FetchUsersUseCaseProtocol {
    func execute() async throws -> [User]
}

protocol FetchAccountsUseCaseProtocol {
    func execute() -> [Account]
}

protocol LoginUseCaseProtocol {
    func execute(username: String, password: String) async throws
}

protocol LogoutUseCaseProtocol {
    func execute()
}

// MARK: - Coordinator Protocols (Navigation)
protocol CoordinatorProtocol: AnyObject {
    func start()
    func showLoginFlow()
    func showHomeFlow()
    func logout()
}

// MARK: - Service Protocols (High-level services)
protocol UserServiceProtocol {
    func fetchUsers() async throws -> [User]
    func getMockAccounts() -> [Account]
}

protocol AuthServiceProtocol {
    func login(username: String, password: String) async throws
    func logout()
    func isValidCredentials(username: String, password: String) -> Bool
}
