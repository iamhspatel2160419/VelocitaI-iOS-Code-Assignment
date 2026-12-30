//
//  PaymentsScreen.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct PaymentsScreen: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "arrow.left.arrow.right")
                .font(.system(size: 48))
                .foregroundColor(.blue)
            
            Text("Payments")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Payment features coming soon")
                .foregroundColor(.gray)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("Payments")
    }
}
