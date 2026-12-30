//
//  UserHeaderView.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

/// Reusable User Header Component
struct UserHeaderView: View {
    let user: User?
    let onLogout: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome,")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    if let user = user {
                        Text(user.name)
                            .font(.title2)
                            .fontWeight(.bold)
                    } else {
                        Text("Loading...")
                            .font(.title2)
                            .redacted(reason: .placeholder)
                    }
                }
                
                Spacer()
                
                Button(action: onLogout) {
                    Image(systemName: "power")
                        .font(.title3)
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Color(.systemGray6))
                        .clipShape(Circle())
                }
            }
            .padding(16)
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        UserHeaderView(
            user: User(id: 1, name: "John Doe", username: "johndoe", email: "john@example.com"),
            onLogout: {}
        )
        
        UserHeaderView(user: nil, onLogout: {})
    }
    .padding()
}
