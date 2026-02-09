//
//  Onboarding4View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 03.02.2026.
//

import SwiftUI

struct Onboarding4View: View {

    @EnvironmentObject private var session: UserSession
    
//    private let mainImage = "cardSuit2"
    private let fallbackImage = "cardSuit2"
    
    private var mainImage: String {
        let saved = session.user?.cardSuitStyle ?? ""
        return saved.isEmpty ? fallbackImage : saved
    }
    
    let onCardTap: () -> Void

    var body: some View {
        VStack(spacing: 15) {

            Text("Click on the map to see it’s meaning.")
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
                .multilineTextAlignment(.center)

            Image(mainImage)
                .resizable()
                .scaledToFit()
                .frame(height: 447)
                .contentShape(Rectangle())
                .onTapGesture {
                    onCardTap()
                }

            Spacer()
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        Onboarding4View(onCardTap: {})
            .environmentObject(UserSession())
    }
}
