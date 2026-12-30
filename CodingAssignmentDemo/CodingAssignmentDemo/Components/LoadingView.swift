//
//  LoadingView.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

/// Reusable Loading View Component
struct LoadingView: View {
    let message: String
    
    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            
            Text(message)
                .font(.body)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    VStack(spacing: 20) {
        LoadingView(message: "Loading user data...")
        LoadingView(message: "Processing login...")
    }
}
