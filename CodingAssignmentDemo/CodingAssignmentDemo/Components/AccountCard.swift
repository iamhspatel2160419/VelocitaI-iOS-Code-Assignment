//
//  AccountCard.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

/// Reusable Account Card Component
struct AccountCard: View {
    let account: Account
    let onTap: () -> Void
    @State private var showDetails = false
    
    var body: some View {
        Button(action: {
            showDetails = true
            onTap()
        }) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(account.type)
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text(account.maskedNumber)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.blue)
                }
                
                Divider()
                
                Text(account.formattedBalance)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            .padding(16)
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(radius: 2)
        }
        .accessibilityValue("Balance: \(account.formattedBalance)")
        .sheet(isPresented: $showDetails) {
            AccountDetailsSheet(account: account, isPresented: $showDetails)
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        AccountCard(
            account: Account(type: "Savings", maskedNumber: "**** 1234", balance: 5250.00),
            onTap: {}
        )
        AccountCard(
            account: Account(type: "Current", maskedNumber: "**** 5678", balance: 12750.00),
            onTap: {}
        )
    }
    .padding()
}

struct AccountDetailsSheet: View {
    let account: Account
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack(spacing: 12) {
                    Image(systemName: "creditcard.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.blue)
                    
                    Text("Account Details")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .padding(.top, 24)
                
                VStack(spacing: 16) {
                    DetailRow(label: "Account Type", value: account.type)
                    Divider()
                    DetailRow(label: "Account Number", value: account.maskedNumber)
                    Divider()
                    DetailRow(label: "Available Balance", value: account.formattedBalance)
                    Divider()
                    DetailRow(label: "Status", value: "Active")
                }
                .padding(16)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                
                Spacer()
            }
            .padding(24)
            .navigationTitle("Account Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        isPresented = false
                    }
                }
            }
        }
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.body)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
