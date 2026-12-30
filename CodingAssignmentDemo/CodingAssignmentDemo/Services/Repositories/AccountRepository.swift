//
//  AccountRepository.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class AccountRepository: AccountRepositoryProtocol {
    func getAccounts() -> [Account] {
        [
            Account(type: "Current Account", maskedNumber: "**** 1234", balance: 5250.00),
            Account(type: "Savings Account", maskedNumber: "**** 5678", balance: 12750.00),
            Account(type: "Credit Card", maskedNumber: "**** 9012", balance: 1200.00)
        ]
    }
}
