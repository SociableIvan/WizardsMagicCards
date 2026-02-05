//
//  MainStyleButton.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//


import SwiftUI

struct SelectableImageButtonStyle: ButtonStyle {

    let isSelected: Bool

    var selectedImageName: String
    var normalImageName: String

//    var width: CGFloat = 157
//    var height: CGFloat = 69

    func makeBody(configuration: Configuration) -> some View {
        ZStack {
            Image(isSelected ? selectedImageName : normalImageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipped()

            configuration.label
        }
        .opacity(configuration.isPressed ? 0.85 : 1.0)
        .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
        .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}


@ViewBuilder
func selectableImageButton(
    title: String,
    isSelected: Binding<Bool>,
    selectedImage: String,
    normalImage: String,
    fontSize: CGFloat = 27,
    action: @escaping () -> Void
) -> some View {
    Button(action: action) {
        Text(title)
            .font(.jaini(.regular, size: fontSize))
            .foregroundColor(.white)
            .offset(y: -3)
            .multilineTextAlignment(.center)
            .lineLimit(2)
    }
    .buttonStyle(
        SelectableImageButtonStyle(
            isSelected: isSelected.wrappedValue,
            selectedImageName: selectedImage,
            normalImageName: normalImage
        )
    )
}
