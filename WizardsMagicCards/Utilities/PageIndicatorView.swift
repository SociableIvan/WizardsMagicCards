//
//  PageIndicatorView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

struct PageIndicatorView: View {

    let totalPages: Int = 5
    let currentPage: Int

    private let indicatorSize = CGSize(width: 46, height: 8)
    private let cornerRadius: CGFloat = 5
    private let borderColor: Color = .pageIndicatorBlue
    private let fillColor: Color = .white
    private let activeColor: Color = .violetCustom

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<totalPages, id: \.self) { index in
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(index == currentPage ? activeColor : fillColor)
                    .frame(width: indicatorSize.width, height: indicatorSize.height)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(borderColor, lineWidth: 1)
                    )
            }
        }
    }
}

#Preview {
    PageIndicatorView(currentPage: 2)
}
