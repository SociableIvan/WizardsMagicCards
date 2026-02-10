//
//  TheoryCardCellView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 08.02.2026.
//
import SwiftUI

struct TheoryCardCellView: View {

    let card: TarotCard

    @EnvironmentObject private var session: UserSession
    
    var body: some View {
        ZStack {
            background
            cellContentView
        }
    }
    
    private var background: some View {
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
//            .frame(width: 260, height: 141)
            .frame(width: session.isSmallScreen ? 220 : 260, height: session.isSmallScreen ? 100 : 141)
    }
    
    private var cellContentView: some View {
        HStack {
            Image(card.cardImage)
                .resizable()
                .scaledToFit()
                .padding(.vertical, 10)
                .padding(.leading, 23)
            
            Spacer()
            
            Text(card.cardName)
                .font(.jaini(.regular, size: session.isSmallScreen ? 20 : 25))
                .foregroundColor(.white)
            
            Spacer()
        }
    }
}
