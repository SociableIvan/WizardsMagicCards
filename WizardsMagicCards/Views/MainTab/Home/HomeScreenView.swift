//
//  HomeScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import SwiftUI

struct HomeScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    
    var body: some View {
        ZStack {
            VStack {
                topBar
                Spacer()
            }
            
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
                CardDetailInfoView(card: session.dailyCardType.card, dayAdvice: session.dailyAdviceText)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .onAppear {
            session.refreshDailyCardIfNeeded()
            session.refreshDailyAdviceIfNeeded()
        }
    }
    
    private var topBar: some View {
        ZStack {
            ZStack {
                Image("btn2")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 68)

                Text(Date.now.formatted(.dateTime.day().month(.twoDigits).year()))
                    .font(.jaini(.regular, size: 32))
                    .foregroundColor(.white)
                    .offset(y: -4)
                    .shadowOutline(
                        color: .violetCustom,
                        radius: 0.1,
                        offset: 0.1,
                        steps: 1
                    )
            }
           
            
            HStack {
                Spacer()

                Button {
                    
                } label: {
                    Image("yesNoImageBtn")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 57)
                }
                .padding(.trailing, 16)
            }
        }
        .frame(height: 68)
    }
}

#Preview {
//    HomeScreenView()
    MainTabView()
        .environmentObject(UserSession())
}
