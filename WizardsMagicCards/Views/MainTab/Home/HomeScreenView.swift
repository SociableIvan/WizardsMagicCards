//
//  HomeScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import SwiftUI

struct HomeScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    
    private enum Route {
        case yesOrNo
    }
    
    @State private var route: Route? = nil
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
            mainContent
                .opacity(route == nil ? 1 : 0)
                .disabled(route != nil)

            destinationView
        }
        .onAppear {
            session.refreshDailyCardIfNeeded()
            session.refreshDailyAdviceIfNeeded()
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
                CardDetailInfoView(card: session.dailyCardType.card, dayAdvice: session.dailyAdviceText)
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
        case .yesOrNo:
            YesOrNotScreenView {
                withAnimation(.easeInOut(duration: 0.25)) {
                    route = nil
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .zIndex(10)
            .transition(.move(edge: .trailing))

        case .none:
            EmptyView()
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
                    withAnimation(.easeInOut(duration: 0.25)) {
                        route = .yesOrNo
                    }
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

