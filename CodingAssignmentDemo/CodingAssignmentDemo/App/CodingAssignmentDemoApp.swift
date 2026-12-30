//
//  CodingAssignmentDemoApp.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI
import Combine

@main
struct CodingAssignmentDemoApp: App {
    @StateObject private var coordinator = AppCoordinator()
    @State private var showSplash = true
    @Environment(\.colorScheme) var colorScheme
    
    var body: some Scene {
        WindowGroup {
            if showSplash {
                SplashScreen(coordinator: coordinator)
                    .onReceive(
                        coordinator.$isLoggedIn.dropFirst(),
                        perform: { _ in
                            showSplash = false
                        }
                    )
                    .preferredColorScheme(nil)
            } else if coordinator.isLoggedIn {
                TabBarView(coordinator: coordinator)
                    .preferredColorScheme(nil)
            } else {
                LoginScreen(
                    coordinator: coordinator,
                    authService: coordinator.getDependencies().authService
                )
                .onReceive(
                    coordinator.$isLoggedIn,
                    perform: { isLoggedIn in
                        if isLoggedIn {
                            showSplash = false
                        }
                    }
                )
                .preferredColorScheme(nil)
            }
        }
    }
}
