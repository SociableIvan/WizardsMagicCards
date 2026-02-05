//
//  AppTextFieldStyle.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//
import SwiftUI

struct AppTextFieldStyle: ViewModifier {
    var height: CGFloat = 60
    var font: Font = .jaini(.regular, size: 16)
    var textColor: Color = .white
    var separatorColor: Color = .white
    var separatorOpacity: Double = 1
    var separatorHeight: CGFloat = 2

    func body(content: Content) -> some View {
        VStack(spacing: 0) {
            content
                .frame(height: height)
                .font(font)
                .foregroundColor(textColor)

            Rectangle()
                .fill(separatorColor)
                .frame(height: separatorHeight)
        }
    }
}

extension View {
    func appTextFieldStyle(
        height: CGFloat = 60,
        font: Font = .jaini(.regular, size: 16),
        textColor: Color = .white,
        autocapitalization: TextInputAutocapitalization = .never,
        separatorColor: Color = .white,
        separatorHeight: CGFloat = 2,
    ) -> some View {
        modifier(AppTextFieldStyle(
            height: height,
            font: font,
            textColor: textColor,
            separatorColor: separatorColor,
            separatorHeight: separatorHeight,
        ))
    }
}
