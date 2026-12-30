//
//  Account.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

struct Account: Identifiable, Sendable {
    let id: UUID = UUID()
    let type: String
    let maskedNumber: String
    let balance: Double
    
    var formattedBalance: String {
        String(format: "£%.2f", balance)
    }
}
