//
//  SettingsScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct SettingsScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    @AppStorage("soundEnabled") private var soundEnabled: Bool = false
    @State private var notificationsEnabled: Bool = true
    
    let onOpenPrivacyPolicy: () -> Void
    let onOpenTerms: () -> Void
    let onOpenPhotoMenu: () -> Void
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
            topBar
            
            ZStack {
                mainViewBackGound
                
                VStack {
                    userPhotoButton
                    sound
                    notifications
                    bottomButtons
                }
                .padding(.vertical, 21)
                .padding(.horizontal, 37)
            }
            .padding(.horizontal, 40)
            .frame(height: 368)
        }
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Settings")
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
                        
                    }
                    .padding(.leading, 45)

                    Spacer()
                }
            }
            Spacer()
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
    
    private var userPhotoButton: some View {
        Button {
            onOpenPhotoMenu()
        } label: {
            ZStack {
                Image("userPhotoFrame")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 130)
                
                Image("addGreenButtonIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25)
                    .padding(.top, 85)

                if let uiImage = session.avatarUIImage {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 74, height: 74)
                        .clipShape(Circle())
                        .offset(y: -5)
                } else {
                    Image("userProfileIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48)
                        .offset(y: -5)
                }
            }
        }
        .buttonStyle(.plain)
    }
    
    private var sound: some View {
        HStack {
            Text("Sound")
                .font(.jaini(.regular, size: 20))
                .foregroundColor(.white)
            Spacer()
            SquereSwitch(isOn: $soundEnabled)
        }
    }
    
    private var notifications: some View {
        HStack {
            Text("Notifications")
                .font(.jaini(.regular, size: 20))
                .foregroundColor(.white)
            Spacer()
            SquereSwitch(isOn: $notificationsEnabled)
        }
    }
    
    private var bottomButtons: some View {
        VStack {
            Button {
                onOpenPrivacyPolicy()
            } label: {
                Image("privacyBtn")
                    .resizable()
                    .scaledToFit()
            }
            
            
            Button {
                onOpenTerms()
            } label: {
                Image("termsBtn")
                    .resizable()
                    .scaledToFit()
            }
        }
    }
}

#Preview {
    SettingsScreenView(onOpenPrivacyPolicy: {}, onOpenTerms: {}, onOpenPhotoMenu: {})
        .environmentObject(UserSession())
}
