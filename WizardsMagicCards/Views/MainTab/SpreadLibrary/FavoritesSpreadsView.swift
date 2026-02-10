//
//  FavoritesSpreadsView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct FavoritesSpreadsView: View {

    @EnvironmentObject private var session: UserSession

    var onBack: (() -> Void)? = nil

    let allSpreads: [SpreadItem]

    private var favoriteSpreads: [SpreadItem] {
        allSpreads
            .filter { session.isFavorite(spreadID: $0.id) }
    }
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                topBar

                ScrollView {
                    content
                }
                .padding(.top, 16)
            }
        }
    }

    private var content: some View {
        Group {
            if favoriteSpreads.isEmpty {
                emptyState
            } else {
                spreadsGrid(items: favoriteSpreads)
            }
        }
        .padding(.horizontal, 24)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Text("No favorites yet")
                .font(.jaini(.regular, size: 32))
                .foregroundColor(.white)
                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.4, steps: 1)

            Text("Tap the heart on any spread to save it here.")
                .font(.abel(.regular, size: 16))
                .foregroundColor(.white.opacity(0.85))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 40)
    }

    private func spreadsGrid(items: [SpreadItem]) -> some View {
        VStack(spacing: 18) {
            ForEach(chunk(items, size: 2), id: \.self) { row in
                HStack(spacing: 20) {
                    ForEach(row) { item in
                        SpreadsCreatorView(title: item.title, layout: item.layout)
                    }
                    if row.count == 1 {
                        Spacer(minLength: 0)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Favorites")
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
                        onBack?()
                    }
                    .padding(.leading, 45)

                    Spacer()
                }
            }
        }
    }

    // MARK: - Helpers

    private func chunk<T: Hashable>(_ array: [T], size: Int) -> [[T]] {
        guard size > 0, !array.isEmpty else { return [] }
        var result: [[T]] = []
        var index = 0
        while index < array.count {
            let end = min(index + size, array.count)
            result.append(Array(array[index..<end]))
            index += size
        }
        return result
    }
}


#Preview {
    FavoritesSpreadsView(
        onBack: {},
        allSpreads: [
            SpreadItem(title: "Linear Spreads", layout: .linear),
            SpreadItem(title: "Balanced Spreads", layout: .balanced),
            SpreadItem(title: "Crossed Spreads", layout: .crossed)
        ]
    )
    .environmentObject(UserSession())
}
