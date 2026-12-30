//
//  AppCoordinator.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import SwiftUI
import Combine

class AppCoordinator: NSObject, ObservableObject {
    @Published var navigationPath = NavigationPath()
    @Published var isLoggedIn = false
    
    private let dependencies: AppDependencies
    
    init(dependencies: AppDependencies = AppDependencies()) {
        self.dependencies = dependencies
        super.init()
    }
    
    func showLoginFlow() {
        isLoggedIn = false
        navigationPath = NavigationPath()
    }
    
    func showHomeFlow() {
        isLoggedIn = true
        navigationPath = NavigationPath()
    }
    
    func logout() {
        showLoginFlow()
    }
    
    func getDependencies() -> AppDependencies {
        dependencies
    }
}
