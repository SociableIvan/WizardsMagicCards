//
//  MeaningCardsView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct MeaningCardsView: View {
    
    let card: TarotCard
    @Environment(\.presentationMode) private var presentationMode
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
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
                    MeaningCardDetailView(card: card)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                VStack {
                    topBar
                    Spacer()
                }
            }
        }
        .background(Color.clear)
        .background(NavigationTransparentBackground())
        .navigationBarHidden(true)
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Meaning")
                    Text("of cards")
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
                    BackButtonView {
                        presentationMode.wrappedValue.dismiss()
                    }
                    Spacer()
                }
                .padding(.leading, 45)
            }
            
        }
    }
}

#Preview {
    MeaningCardsView(card: TarotCardType.death.card)
}
