//
//  MainTabView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import SwiftUI

struct MainTabView: View {
    
    @State private var selectedTab = 0
    private let tabBarHeight: CGFloat = 90
    
    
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
        }
//        .animation(.easeInOut(duration: 0.25), value: showUserProfile)
//        .animation(.easeInOut(duration: 0.25), value: showPrivacyPolicy)
//        .animation(.easeInOut(duration: 0.25), value: showTerms)
    }
    
    init() {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithTransparentBackground()

            UINavigationBar.appearance().standardAppearance = appearance
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
            UINavigationBar.appearance().compactAppearance = appearance

            UINavigationController().view.backgroundColor = .clear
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
//        case 3:
//            SettingsScreenView(
//                onOpenProfile: { showUserProfile = true },
//                onOpenPrivacyPolicy: { showPrivacyPolicy = true },
//                onOpenTerms: { showTerms = true }
//            )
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
