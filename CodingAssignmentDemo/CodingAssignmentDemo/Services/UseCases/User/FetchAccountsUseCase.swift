//
//  FetchAccountsUseCase.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class FetchAccountsUseCase: FetchAccountsUseCaseProtocol {
    private let accountRepository: AccountRepositoryProtocol
    
    init(accountRepository: AccountRepositoryProtocol) {
        self.accountRepository = accountRepository
    }
    
    func execute() -> [Account] {
        accountRepository.getAccounts()
    }
}
