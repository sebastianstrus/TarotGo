//
//  AppViewModel.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class AppViewModel: ObservableObject {
    @Published var showSplashScreen: Bool = true
    @Published var navigationPath = NavigationPath()
    @Published var shouldDismissToRoot: Bool = false
    
    func completeSplashScreen() {
        withAnimation(.easeOut(duration: 0.5)) {
            showSplashScreen = false
        }
    }
    
    func returnToHome() {
        navigationPath = NavigationPath()
        shouldDismissToRoot = true
        // Reset after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.shouldDismissToRoot = false
        }
    }
}
