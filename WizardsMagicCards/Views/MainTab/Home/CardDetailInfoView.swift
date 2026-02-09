//
//  CardDetailInfoView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import SwiftUI

struct CardDetailInfoView: View {

    let card: TarotCard
    let dayAdvice: String

    var body: some View {
        VStack(spacing: 0) {
            Color.clear.frame(height: 100)
            
            Image(card.cardImage)
                .resizable()
                .scaledToFit()
                .frame(width: 243)
                
            Text(card.cardName.uppercased())
                .font(.custom("Jaini-Regular", size: 50))
                .foregroundColor(.white)
                .shadow(color: .violetCustom, radius: 0, x: 0, y: 2)
                .shadow(color: .violetCustom, radius: 0, x: 0, y: -2)
                .shadow(color: .violetCustom, radius: 0, x: 2, y: 0)
                .shadow(color: .violetCustom, radius: 0, x: -2, y: 0)
                .multilineTextAlignment(.center)
                
            
            HStack {
                Text("Advice")
                    .font(.jaini(.regular, size: 30))
                    .foregroundColor(.white)
                    .shadow(color: .violetCustom, radius: 0, x: 0, y: 1)
                    .shadow(color: .violetCustom, radius: 0, x: 0, y: -1)
                    .shadow(color: .violetCustom, radius: 0, x: 1, y: 0)
                    .shadow(color: .violetCustom, radius: 0, x: -1, y: 0)
                Spacer()
            }
            .padding(.leading, 46)
            .padding(.bottom, 10)
            
            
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
                
                Text(dayAdvice)
                    .padding(.horizontal, 20)
                    .multilineTextAlignment(.center)
                    .font(.abel(.regular, size: 15))
                    .foregroundColor(.white)
                
            }
            .frame(height: 230)
            .padding(.horizontal, 46)
            .padding(.bottom, 30)
        }
    }
}

#Preview {
    CardDetailInfoView(card: .init(
        cardImage: "cardDeath",
        cardName: "Death",
        infoText: ""
    ), dayAdvice: "Day advice")
}
