//
//  BackButtonView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 08.02.2026.
//

import SwiftUI

struct BackButtonView: View {

    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Image("btn3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60)

                Image("backButtonIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 26)
                    .padding(.trailing, 3)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    BackButtonView {
        print("Back tapped")
    }
}
