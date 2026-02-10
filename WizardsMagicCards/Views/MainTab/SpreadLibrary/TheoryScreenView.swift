//
//  TheoryScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 08.02.2026.
//

import SwiftUI

struct TheoryScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    
    @State private var selectedTrainingCategory: TrainingCategory? = nil
    @State private var isTrainingDetailActive: Bool = false
    @State private var selectedCard: TarotCard? = nil
    @State private var isMeaningCardActive: Bool = false
    
    var onBack: (() -> Void)? = nil
    
    private let cards: [TarotCard] = TarotCardType.allCases.map(\.card)
    private var gridRows: [GridItem] {
        [GridItem(.fixed(session.isSmallScreen ? 103 : 145), spacing: session.isSmallScreen ? 5 : 20),
         GridItem(.fixed(session.isSmallScreen ? 103 : 145), spacing: session.isSmallScreen ? 5 : 20)]
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                topBar
                meaningOfCards
                    .padding(.top, 10)

                training
                    .padding(.top, session.isSmallScreen ? 5 : 20)

                NavigationLink(
                    destination: destinationView,
                    isActive: $isTrainingDetailActive
                ) {
                    EmptyView()
                }
                .hidden()
                
                
                NavigationLink(
                    destination: meaningCardDestinationView,
                    isActive: $isMeaningCardActive
                ) {
                    EmptyView()
                }
                .hidden()
            }
            .background(Color.clear)
            .navigationBarHidden(true)
            .background(NavigationTransparentBackground())
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .background(Color.clear)
    }
    
    @ViewBuilder
    private var meaningCardDestinationView: some View {
        if let card = selectedCard {
            MeaningCardsView(card: card)
        } else {
            EmptyView()
        }
    }

    @ViewBuilder
    private var destinationView: some View {
        if let category = selectedTrainingCategory {
            TrainingDetailView(category: category)
        } else {
            EmptyView()
        }
    }
    
    private var training: some View {
        ScrollViewWithCustomScrollbar(
            trackWidth: 9,
            trackPaddingRight: 14,
            trackCornerRadius: 15,
            trackColor: .white,
            thumbWidth: 14,
            thumbCornerRadius: 4,
            thumbColor: .customScrollViewThumb,
            thumbHeight: 34,
            topInset: 1,
            bottomInset: 20
        ) {
            trainingContent
                .padding(.horizontal, 75)
                
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                Text("Theory")
                    .font(.jaini(.regular, size: 40))
                    .foregroundColor(.white)
                    .offset(y: -4)
                    .shadowOutline(
                        color: .violetCustom, radius: 0.1, offset: 0.5, steps: 1
                    )
                
                HStack {
                    BackButtonView {
                        onBack?()
                    }
                        .padding(.leading, 45)
                    Spacer()
                }
            }
            
        }
    }
    
    private var meaningOfCards: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Meaning of cards")
                    .font(.jaini(.regular, size: 32))
                    .foregroundColor(.white)
                    .shadowOutline(
                        color: .violetCustom,
                        radius: 0.1,
                        offset: 0.4,
                        steps: 1
                    )
                    .padding(.leading, 45)

                Spacer()
            }

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(
                    rows: gridRows,
                    spacing: 14
                ) {
                    ForEach(cards) { card in
                        Button {
                            selectedCard = card
                            isMeaningCardActive = true
                        } label: {
                            TheoryCardCellView(card: card)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.leading, 45)
            }
            .padding(.top, 10)
        }
    }
    
    private var trainingContent: some View {
        VStack(spacing: 15) {
            HStack {
                Text("Training")
                    .foregroundColor(.white)
                    .font(.jaini(.regular, size: 32))
                    .shadow(color: .violetCustom, radius: 0, x: 0, y: 1)
                    .shadow(color: .violetCustom, radius: 0, x: 0, y: -1)
                    .shadow(color: .violetCustom, radius: 0, x: 1, y: 0)
                    .shadow(color: .violetCustom, radius: 0, x: -1, y: 0)
                
                Spacer()
            }
            
            HStack(spacing: 10) {
                Button {
                    selectedTrainingCategory = .majorArcana
                    isTrainingDetailActive = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.ultraThinMaterial.opacity(0.4))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.cardInfoBackground.opacity(0.75))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white, .customScrollViewThumb],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 2
                                    )
                            )
                        
                        Text("Major\n Arcana")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.abel(.regular, size: 20))
                    }
                    .frame(width: 113, height: 113)
                }
                
                Button {
                    selectedTrainingCategory = .suitOfCups
                    isTrainingDetailActive = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.ultraThinMaterial.opacity(0.4))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.cardInfoBackground.opacity(0.75))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white, .customScrollViewThumb],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 2
                                    )
                            )
                        
                        Text("Suit\nof Cups")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.abel(.regular, size: 20))
                    }
                    .frame(width: 113, height: 113)
                }
            }
            
            
            HStack(spacing: 10) {
                Button {
                    selectedTrainingCategory = .suitOfPentacles
                    isTrainingDetailActive = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.ultraThinMaterial.opacity(0.4))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.cardInfoBackground.opacity(0.75))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white, .customScrollViewThumb],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 2
                                    )
                            )
                        
                        Text("Suit\nof Pentacles")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.abel(.regular, size: 20))
                    }
                    .frame(width: 113, height: 113)
                }
                
                Button {
                    selectedTrainingCategory = .suitOfWands
                    isTrainingDetailActive = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.ultraThinMaterial.opacity(0.4))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.cardInfoBackground.opacity(0.75))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white, .customScrollViewThumb],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 2
                                    )
                            )
                        
                        Text("Suit\nof Wands")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.abel(.regular, size: 20))
                    }
                    .frame(width: 113, height: 113)
                }
            }
            
            HStack {
                Button {
                    selectedTrainingCategory = .suitOfSwords
                    isTrainingDetailActive = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.ultraThinMaterial.opacity(0.4))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.cardInfoBackground.opacity(0.75))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white, .customScrollViewThumb],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ),
                                        lineWidth: 2
                                    )
                            )
                        
                        Text("Suit\nof Swords")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.abel(.regular, size: 20))
                    }
                    .frame(width: 113, height: 113)
                }
            }
            
        }
        
    }
}

#Preview {
    TheoryScreenView() {}
}
