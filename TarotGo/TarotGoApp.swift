//
//  TarotGoApp.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import SwiftUI
import SwiftData

@main
struct TarotGoApp: App {
    @StateObject private var appViewModel = AppViewModel()
    @StateObject private var subscriptionService = SubscriptionService.shared
    @State private var languageManager = LanguageManager.shared
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            DestinyMatrixSession.self,
            CoupleMatrixSession.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    init() {
        // Preload sounds on app launch
        SoundService.shared.preloadSounds()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appViewModel)
                .environmentObject(subscriptionService)
                .environment(languageManager)
                .environment(\.locale, languageManager.interfaceLocale)
                // Rebuild the view tree on language change so every
                // `L10n` string is looked up again.
                .id(languageManager.language)
        }
        .modelContainer(sharedModelContainer)
    }
}

struct RootView: View {
    @EnvironmentObject var appViewModel: AppViewModel
    
    var body: some View {
        ZStack {
            if appViewModel.showSplashScreen {
                SplashScreenView {
                    appViewModel.completeSplashScreen()
                }
                .transition(.opacity)
            } else {
                DestinyMatrixView()
                    .transition(.opacity)
            }
        }
        .preferredColorScheme(.dark)
        .animation(.easeInOut(duration: 0.5), value: appViewModel.showSplashScreen)
    }
}
