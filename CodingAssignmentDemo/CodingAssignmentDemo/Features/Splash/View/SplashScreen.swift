//
//  SplashScreen.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct SplashScreen: View {
    @ObservedObject var coordinator: AppCoordinator
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.blue.opacity(0.4)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: "building.2.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                    .scaleEffect(isAnimating ? 1.1 : 1.0)
                
                Text("FinanceHub")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Your Personal Banking App")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.8))
            }
        }
        .preferredColorScheme(nil)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.8)) {
                isAnimating = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                coordinator.showLoginFlow()
            }
        }
    }
}

#Preview {
    SplashScreen(coordinator: AppCoordinator())
}
