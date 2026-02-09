//
//  SpreadLibraryScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct SpreadLibraryScreenView: View {
    
    private enum Route {
            case theory
            case spreads(SpreadCategory)
            case favorites
        }

        enum SpreadCategory {
            case daily
            case relationships
            case work
            case spiritual

            var title: String {
                switch self {
                case .daily: return "Daily"
                case .relationships: return "Relationships"
                case .work: return "Work"
                case .spiritual: return "Spiritual"
                }
            }
        }

    
    @State private var route: Route? = nil
    
    var body: some View {
            ZStack {
                Image("mainBGImage")
                    .resizable()
                    .ignoresSafeArea()

                ZStack {
                    mainContent
                        .opacity(route == nil ? 1 : 0)
                        .disabled(route != nil)

                    destinationView
                }
            }
        }

        private var mainContent: some View {
            ZStack {
                ScrollViewWithCustomScrollbar(
                    trackWidth: 9,
                    trackPaddingRight: 14,
                    trackCornerRadius: 15,
                    trackColor: .white,
                    thumbWidth: 14,
                    thumbCornerRadius: 4,
                    thumbColor: .customScrollViewThumb,
                    thumbHeight: 34,
                    topInset: 140,
                    bottomInset: 270
                ) {
                    spreadsMenu
                        .padding(.top, 110)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                VStack {
                    topBar
                    Spacer()
                }
            }
        }

    @ViewBuilder
    private var destinationView: some View {
        switch route {
        case .favorites:
            FavoritesSpreadsView(
                    onBack: { withAnimation(.easeInOut(duration: 0.25)) { route = nil } },
                    allSpreads: allSpreads
                )
                .transition(.move(edge: .trailing))
            
        case .theory:
            TheoryScreenView {
                withAnimation(.easeInOut(duration: 0.25)) { route = nil }
            }
            .transition(.move(edge: .trailing))
            
        case .spreads(let category):
            ShowSpredsView(category: category) {
                withAnimation(.easeInOut(duration: 0.25)) { route = nil }
            }
            .transition(.move(edge: .trailing))
            
        case .none:
            EmptyView()
        }
    }

    
    
    
    private var spreadsMenu: some View {
        VStack(spacing: 6) {
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .favorites
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Favorites")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .spreads(.daily)
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Daily")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .spreads(.relationships)
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Relationships")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .spreads(.work)
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Work")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .spreads(.spiritual)
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Spiritual")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = .theory
                }
            } label: {
                ZStack {
                    Image("btn2")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 77)
                    
                    Text("Theory")
                        .font(.jaini(.regular, size: 32))
                        .foregroundColor(.white)
                        .offset(y: -4)
                }
            }
            
            
            
            Text("Card style")
                .font(.jaini(.regular, size: 50))
                .foregroundColor(.white)
                .shadow(color: .violetCustom, radius: 0, x: 0, y: 1)
                .shadow(color: .violetCustom, radius: 0, x: 0, y: -1)
                .shadow(color: .violetCustom, radius: 0, x: 1, y: 0)
                .shadow(color: .violetCustom, radius: 0, x: -1, y: 0)
            
            HStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 110)
                
                Image("cardSuit2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 110)
                
                Image("cardSuit3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 110)
            }
            .padding(.horizontal, 10)
            
            
        }
        
    }
    
    
    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Spread")
                    Text("Library")
                }
                .multilineTextAlignment(.center)
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .offset(y: -4)
                .shadowOutline(
                    color: .violetCustom,
                    radius: 0.1,
                    offset: 0.5,
                    steps: 1
                )
                
                HStack {
                    BackButtonView {  }
                    Spacer()
                }
                .padding(.leading, 45)
            }
            
        }
    }
    
    private let allSpreads: [SpreadItem] = [
        // Daily
        .init(title: "Linear Spreads", layout: .linear),
        .init(title: "Balanced Spreads", layout: .balanced),
        .init(title: "Crossed Spreads", layout: .crossed),

        // Relationships
        .init(title: "5-Card Crossed\nSpreads", layout: .fiveCardCrosseds),
        .init(title: "Compatibility Love\nSpreads", layout: .sevenCardSpreads),
        .init(title: "3-Card Love", layout: .linear),

        // Work
        .init(title: "Self Alignment\nBusiness Spread", layout: .nineCardSpreads),
        .init(title: "Compatibility Work\nSpreads", layout: .sevenCardSpreads),
        .init(title: "3-Card Work", layout: .linear),

        // Spiritual
        .init(title: "Dream Messages\nSpread", layout: .dreamMessages),
        .init(title: "Dream Mirror\nSpread", layout: .dreamMirror),
        .init(title: "The New Years\nSpread", layout: .newYear)
    ]
}

#Preview {
    SpreadLibraryScreenView()
}
