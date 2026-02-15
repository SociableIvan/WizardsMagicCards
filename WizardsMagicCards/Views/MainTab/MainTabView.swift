//
//  MainTabView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import SwiftUI
import AVFoundation

struct MainTabView: View {
    
    @EnvironmentObject private var session: UserSession
    @State private var showAvatarPicker = false
    @State private var showCameraPicker = false
    @State private var showCameraAccessAlert = false
    @State private var showNoCameraAlert = false
    @State private var selectedTab = 0
    private let tabBarHeight: CGFloat = 90
    @AppStorage("soundEnabled") private var soundEnabled: Bool = false
    @State private var activeOverlay: ActiveOverlay? = nil
    
    private enum ActiveOverlay {
        case userPhotoMenu
        case privacyPolicy
        case terms
    }
    
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                contentView
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                CustomTabBarView(selectedTab: $selectedTab)
                    .frame(height: tabBarHeight)
                    .background(Color.violetCustom)
                    .clipShape(TopRoundedShape(radius: 20))
                    
            }
            .ignoresSafeArea(edges: .bottom)
            .background(Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            )

            if let activeOverlay {
                switch activeOverlay {
                    case .userPhotoMenu:
                    Color.black.opacity(0.35)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                self.activeOverlay = nil
                            }
                        }
                        .transition(.opacity)
                        .zIndex(50)

                    UserPhotoBottomSheet(
                        onClose: {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                self.activeOverlay = nil
                            }
                        },
                        onFirst: {
                            withAnimation(.easeInOut(duration: 0.25)) { self.activeOverlay = nil }
                            showAvatarPicker = true
                        },
                        onSecond: {
                            withAnimation(.easeInOut(duration: 0.25)) { self.activeOverlay = nil }
                            openCameraWithPermissionCheck()
                        }
                    )
                    .transition(.move(edge: .bottom))
                    .zIndex(60)

                    case .privacyPolicy:
                        PrivacyPolicyViewScreen(onBack: { self.activeOverlay = nil })
                        .transition(.opacity)
                        .zIndex(80)

                    case .terms:
                        TermsOfUseView(onBack: { self.activeOverlay = nil })
                            .transition(.opacity)
                            .zIndex(80)
                    }
                }
        }
        .contentShape(Rectangle())
            .simultaneousGesture(
                TapGesture().onEnded {
                    AppSounds.playTapIfAllowed(soundEnabled)
                }
            )
        .sheet(isPresented: $showAvatarPicker) {
            AvatarPickerSheet { image in
                session.updateAvatar(image)
            }
        }
        .fullScreenCover(isPresented: $showCameraPicker) {
            CameraPicker { image in
                session.updateAvatar(image)
            }
            .ignoresSafeArea()
        }
        .alert("Camera is not available", isPresented: $showNoCameraAlert) {
            Button("OK", role: .cancel) { }
        }
        .alert("Camera Access Needed", isPresented: $showCameraAccessAlert) {
            Button("Open Settings") {
                guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
                UIApplication.shared.open(url)
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Allow camera access in Settings to take a picture.")
        }
    }
    
    @ViewBuilder
    private var contentView: some View {
        switch selectedTab {
        case 0:
            HomeScreenView()
        case 1:
            FortuneTellingScreenView()
        case 2:
            SpreadLibraryScreenView()
        case 3:
            SettingsScreenView(
                onOpenPrivacyPolicy: { activeOverlay = .privacyPolicy },
                onOpenTerms: { activeOverlay = .terms },
                onOpenPhotoMenu: {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        activeOverlay = .userPhotoMenu
                    }
                }
            )
        default:
            Color.clear
        }
    }
}

private struct CustomTabBarView: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack {
            tabButton(imageName: "homeTabButton", index: 0)
            Spacer()
            tabButton(imageName: "fortuneTellingTabBtn", index: 1)
            Spacer()
            tabButton(imageName: "cardSpreadTabBtn", index: 2)
            Spacer()
            tabButton(imageName: "settingsTabBtn", index: 3)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 29)
    }
    
    private func tabButton(
        imageName: String,
        index: Int
    ) -> some View {
        let isSelected = selectedTab == index

        return Button {
            withAnimation(.easeInOut(duration: 0.25)) {
                selectedTab = index
            }
        } label: {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(
                    width: isSelected ? 74 : 61,
                    height: isSelected ? 74 : 61
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MainTabView()
        .environmentObject(UserSession())
}

// MARK: - helper
 fileprivate struct TopRoundedShape: Shape {
    var radius: CGFloat = 35

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: [.topLeft, .topRight],
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}


extension MainTabView {
    private func openCameraWithPermissionCheck() {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            showNoCameraAlert = true
            return
        }

        let status = AVCaptureDevice.authorizationStatus(for: .video)

        switch status {
        case .authorized:
            showCameraPicker = true

        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        showCameraPicker = true
                    } else {
                        showCameraAccessAlert = true
                    }
                }
            }

        case .denied, .restricted:
            showCameraAccessAlert = true

        @unknown default:
            showCameraAccessAlert = true
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(UserSession())
}
