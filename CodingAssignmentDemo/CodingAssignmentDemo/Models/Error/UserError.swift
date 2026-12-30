//
//  Models.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

enum UserError: LocalizedError, Sendable {
    case networkError
    case decodingError
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .networkError:
            return "Failed to load user information"
        case .decodingError:
            return "Failed to parse user data"
        case .unknown:
            return "An unknown error occurred"
        }
    }
}
