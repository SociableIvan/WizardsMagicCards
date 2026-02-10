//
//  ShowSpredsView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct ShowSpredsView: View {
    
    @EnvironmentObject private var session: UserSession
    
    let category: SpreadLibraryScreenView.SpreadCategory
    var onBack: (() -> Void)? = nil
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
            if session.isSmallScreen {
                VStack {
                    topBar
                    ScrollView(showsIndicators: false) {
                        contentView
                    }
                }
            } else {
                VStack {
                    topBar
                    Spacer()
                    contentView
                    Spacer()
                }
            }
            
        }
    }
    
    @ViewBuilder
    private var contentView: some View {
        switch category {
        case .daily:
            VStack(spacing: 40) {
                HStack(spacing: 20) {
                    SpreadsCreatorView(title: "Linear Spreads", layout: .linear)
                    SpreadsCreatorView(title: "Balanced Spreads", layout: .balanced)
                }
                SpreadsCreatorView(title: "Crossed Spreads", layout: .crossed)
            }

        case .relationships:
            VStack(spacing: 40) {
                HStack(spacing: 20) {
                    SpreadsCreatorView(title: "5-Card Crossed\nSpreads", layout: .fiveCardCrosseds)
                    SpreadsCreatorView(title: "Compatibility Love\nSpreads", layout: .sevenCardSpreads)
                }
                SpreadsCreatorView(title: "3-Card Love", layout: .linear)
            }

        case .work:
            VStack(spacing: 40) {
                HStack(spacing: 20) {
                    SpreadsCreatorView(title: "Self Alignment\nBusiness Spread", layout: .nineCardSpreads)
                    SpreadsCreatorView(title: "Compatibility Work\nSpreads", layout: .sevenCardSpreads)
                }
                SpreadsCreatorView(title: "3-Card Work", layout: .linear)
            }
            
        case .spiritual:
            VStack(spacing: 40) {
                HStack(spacing: 20) {
                    SpreadsCreatorView(title: "Dream Messages\nSpread", layout: .dreamMessages)
                    SpreadsCreatorView(title: "Dream Mirror\nSpread", layout: .dreamMirror)
                }
                SpreadsCreatorView(title: "The New Years\nSpread", layout: .newYear)
            }
        }
    }
    
    
    private var topBar: some View {
        VStack {
            ZStack {
                Text(category.title)
                    .textCase(.uppercase)
                    .multilineTextAlignment(.center)
                    .font(.jaini(.regular, size: category.titleFontSize))
                    .foregroundColor(.white)
                    .offset(y: -4)
                    .shadowOutline(
                        color: .violetCustom,
                        radius: 0.1,
                        offset: 0.5,
                        steps: 1
                    )
                
                HStack {
                    BackButtonView { onBack?() }
                    Spacer()
                }
                .padding(.leading, 45)
            }
        }
    }
}
