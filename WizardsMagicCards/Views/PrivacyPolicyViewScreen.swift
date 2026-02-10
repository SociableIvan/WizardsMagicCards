//
//  PrivacyPolicyViewScreen.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct PrivacyPolicyViewScreen: View {
    
    let onBack: () -> Void
    
    private let privacyText: String = """
 Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
 """
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                topBar
                
                ZStack(alignment: .topTrailing) {
                    mainViewBackGound
                    
                    Button {
                        onBack()
                    } label: {
                        Image("closeRedButtonImage")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40)
                            
                    }
                    .padding(.trailing, -20)
                    .padding(.top, -20)

                    VStack {
                        Text(privacyText)
                            .font(.abel(.regular, size: 16))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.vertical, 25)
                    .padding(.horizontal, 20)
                }
                .padding(.horizontal, 40)
            }
        }
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Privacy")
                    Text("policy")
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
                        onBack()
                    }
                    .padding(.leading, 45)

                    Spacer()
                }
            }
        }
    }
    
    private var mainViewBackGound: some View {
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
    }
}

#Preview {
    PrivacyPolicyViewScreen() {}
}
