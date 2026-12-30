//
//  ErrorBanner.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

/// Reusable Error Banner Component
struct ErrorBanner: View {
    let message: String
    let onDismiss: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "exclamationmark.circle.fill")
                    .foregroundColor(.red)
                
                Text(message)
                    .font(.body)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(12)
        .background(Color(.systemRed).opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    VStack(spacing: 12) {
        ErrorBanner(message: "Invalid username or password", onDismiss: {})
        ErrorBanner(message: "Network connection error", onDismiss: {})
    }
    .padding()
}
