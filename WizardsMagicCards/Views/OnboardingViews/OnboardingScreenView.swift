//
//  OnboardingScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

struct OnboardingScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    @State private var showIntroduction = false
    
    @State private var onboarding3SelectedSuit: String = "cardSuit2"
    
    @State private var currentPage = 0
    @State private var onboarding1Selected: Set<Onboarding1Option> = []
    @State private var onboarding2Selected: Onboarding2Option? = nil
    
    private let totalPages = 5

    var body: some View {
        ZStack {
            
            ZStack {
                Image("mainBGImage")
                    .resizable()
                    .ignoresSafeArea()

                if currentPage == 4 {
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
                            onboardingPage
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                        VStack {
                            Text("Click on the map to see\nit’s meaning.")
                                .font(.jaini(.regular, size: 40))
                                .foregroundColor(.white)
                                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
                                .multilineTextAlignment(.center)
                                .padding(.top, 10)
                                .background(Color.clear)

                            Spacer()
                        }
                    }
                } else {
                    VStack {
                        onboardingPage
                            .frame(maxWidth: .infinity)
                            .transition(pageTransition)
                            .id(currentPage)
                            .padding(.top, 10)

                        if currentPage != 3 {
                            OnboardingActionButton(title: "NEXT") { goNext() }
                                .disabled(!isNextEnabled)
                                .padding(.bottom, currentPage == 0 ? 0 : 50)
                        }
                    }
                }

                VStack {
                    PageIndicatorView(currentPage: currentPage)
                    Spacer()
                }
            }
          
            if showIntroduction {
                IntroductionScreenView()
                    .environmentObject(session)
                    .transition(.opacity)
                    .zIndex(999)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: showIntroduction)
    }
    
    @ViewBuilder
    private var onboardingPage: some View {
        switch currentPage {
        case 0:
            Onboarding1View(selected: $onboarding1Selected)
        case 1:
            Onboarding2View(selected: $onboarding2Selected)
        case 2:
            Onboarding3View(selectedSuitImageName: $onboarding3SelectedSuit)
        case 3:
            Onboarding4View(onCardTap: goNextWithFade)
        case 4:
            Onboarding5View {
                withAnimation(.easeInOut(duration: 0.35)) {
                    showIntroduction = true
                }
            }
        default:
            EmptyView()
        }
    }
    
    
   
    
    private var pageTransition: AnyTransition {
        return .asymmetric(
            insertion: .move(edge: .trailing).combined(with: .opacity),
            removal: .move(edge: .leading).combined(with: .opacity)
        )
    }
    
    private var isNextEnabled: Bool {
        switch currentPage {
        case 0:
            return !onboarding1Selected.isEmpty
        case 1:
            return onboarding2Selected != nil
        default:
            return true
        }
    }
    
    private func goNextWithFade() {
        guard currentPage < totalPages - 1 else { return }
        withAnimation(.easeInOut(duration: 0.35)) {
            currentPage += 1
        }
    }
    
    private func goNext() {
        guard currentPage < totalPages - 1 else { return }

        if currentPage == 2 {
            session.updateCardSuitStyle(onboarding3SelectedSuit)
        }

        withAnimation(.easeInOut(duration: 0.35)) {
            currentPage += 1
        }
    }
}

#Preview {
    OnboardingScreenView()
}

