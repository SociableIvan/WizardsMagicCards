//
//  FortuneTellingScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 08.02.2026.
//

import SwiftUI

struct FortuneTellingScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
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
               contentView
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            VStack {
                topBar
                    .padding(.horizontal, 46)
                Spacer()
            }
            
        }
        .onAppear {
            session.refreshDailyAdviceIfNeeded()
        }
    }
    
    private var contentView: some View {
        VStack {
            Image("cristalBallImage")
                .resizable()
                .scaledToFit()
                .padding(.horizontal, 66)
            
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
            .padding(.vertical, 10)
            
            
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
                
                Text(session.dailyAdviceText)
                    .padding(.horizontal, 20)
                    .multilineTextAlignment(.center)
                    .font(.abel(.regular, size: 15))
                    .foregroundColor(.white)
                
            }
            .frame(height: 240)
            .padding(.horizontal, 46)
            .padding(.bottom, 30)
        }
        .padding(.top, 130)
    }
    
    private var topBar: some View {
        ZStack {
            VStack(spacing: -10) {
                Text("Fortune")
                Text("telling")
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
                BackButtonView { }
                Spacer()
            }
        }
    }
}

#Preview {
    FortuneTellingScreenView()
        .environmentObject(UserSession())
}
