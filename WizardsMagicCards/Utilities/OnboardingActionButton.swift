//
//  OnboardingActionButton.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

struct OnboardingActionButton: View {

    let title: String
    var width: CGFloat = 157
    var height: CGFloat = 69
    var imageName: String = "btn1"
    var strokeColor: Color = .violetCustom
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: width, height: height)
                    .clipped()
                
                Text(title)
                    .font(.jaini(.regular, size: 40))
                    .foregroundColor(.white)
                    .shadowOutline(color: .violetCustom, radius: 0, offset: 0.5)
                    .offset(y: -3)
                
            }
            .frame(width: width, height: height)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    OnboardingActionButton(title: "NEXT") { }
        .padding()
        .background(.black)
}
