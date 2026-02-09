//
//  TrainingDetailView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct TrainingDetailView: View {
    
    let category: TrainingCategory

    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()

            ZStack {
                topBar

                VStack(spacing: 25) {
                    mainTitleText
                    infoText
                }
            }
        }
        .background(NavigationTransparentBackground())
        .navigationBarHidden(true)
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                Text("Training")
                    .font(.jaini(.regular, size: 40))
                    .foregroundColor(.white)
                    .offset(y: -4)
                    .shadowOutline(
                        color: .violetCustom, radius: 0.1, offset: 0.5, steps: 1
                    )
                
                HStack {
                    BackButtonView {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .padding(.leading, 45)
                    Spacer()
                }
            }
            Spacer()
        }
    }
    
    private var mainTitleText: some View {
        Text(category.title)
            .textCase(.uppercase)
            .font(.jaini(.regular, size: 50))
            .foregroundColor(.white)
            .shadowOutline(color: .violetCustom, radius: 0.2, offset: 0.5, steps: 1)
    }
    
    private var infoText: some View {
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
            
            Text(category.info)
                .padding(.horizontal, 20)
                .multilineTextAlignment(.center)
                .font(.abel(.regular, size: 15))
                .foregroundColor(.white)
            
        }
        .frame(height: 121)
        .padding(.horizontal, 46)
        .padding(.bottom, 30)
    }
    
}
#Preview {
    TrainingDetailView(category: .suitOfCups)
}
