//
//  WizardsMagicCardsApp.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

@main
struct WizardsMagicCardsApp: App {
    
    @StateObject private var session = UserSession()
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            Group {
                if hasSeenOnboarding {
                    MainTabView()
                        .environmentObject(session)
                        .onAppear {
                            session.updateScreenMetricsIfNeeded()
                        }
                } else {
                    OnboardingScreenView()
                        .environmentObject(session)
                }
            }
        }
    }
}
