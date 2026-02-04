//
//  Onboarding5View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 03.02.2026.
//

import SwiftUI

struct Onboarding5View: View {

    private let mainImage = "cardDeath"

    var body: some View {
        VStack(spacing: 0) {
            Color.clear.frame(height: 120)
            
            Image("cardDeath")
                .resizable()
                .scaledToFit()
                .frame(width: 243)
                
            Text("DEATH")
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
                
                Text("Transformation through endings. This card signifies releasing the old to make room for powerful renewal, change, and rebirth in your life."
                )
                .padding(.horizontal, 20)
                .multilineTextAlignment(.center)
                .font(.abel(.regular, size: 15))
                .foregroundColor(.white)
                
            }
            .frame(height: 140)
            .padding(.horizontal, 46)
            
            
            Button {
                
            } label: {
                ZStack {
                    Image("btn1")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 157, height: 69)
                        .clipped()
                    
                    Text("Start")
                        .font(.jaini(.regular, size: 40))
                        .foregroundColor(.white)
                        .offset(y: -5)
                        .shadow(color: .violetCustom, radius: 0, x: 0, y: 1)
                        .shadow(color: .violetCustom, radius: 0, x: 0, y: -1)
                        .shadow(color: .violetCustom, radius: 0, x: 1, y: 0)
                        .shadow(color: .violetCustom, radius: 0, x: -1, y: 0)
                }
                .frame(width: 157, height: 69)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .padding(.vertical, 45)
        }
    }
    
    private var infoAboutCard: some View {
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
            
            Text("Transformation through endings. This card signifies releasing the old to make room for powerful renewal, change, and rebirth in your life.")
                .font(.abel(.regular, size: 15))
                .padding(.horizontal, 20)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
        }
        .frame(height: 140)
    }
}

#Preview {
//    ZStack {
//        Color.black.ignoresSafeArea()
//        Onboarding5View()
//    }
    OnboardingScreenView()
}
