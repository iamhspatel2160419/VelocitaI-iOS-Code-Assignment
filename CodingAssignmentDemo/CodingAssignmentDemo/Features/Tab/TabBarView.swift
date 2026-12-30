//
//  TabBarView.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI

struct TabBarView: View {
    @ObservedObject var coordinator: AppCoordinator
    @State private var selectedTab: Tab = .home
    @Environment(\.sizeCategory) var sizeCategory
    
    enum Tab {
        case home
        case payments
        case cards
        case profile
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeScreen(userService: coordinator.getDependencies().userService)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)
            
            PaymentsScreen()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
                .tag(Tab.payments)
            
            CardsScreen()
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }
                .tag(Tab.cards)
            
            ProfileScreen(coordinator: coordinator, userService: coordinator.getDependencies().userService)
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(Tab.profile)
        }
        .tint(.blue)
        .preferredColorScheme(nil)
    }
}
