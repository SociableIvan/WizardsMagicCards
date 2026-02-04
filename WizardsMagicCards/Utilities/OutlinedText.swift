//
//  OutlinedText.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

extension View {
    /// Робить обводку за рахунок тіні в усі сторони.
    /// - Parameters:
    ///   - color: колір обводки
    ///   - radius: blur тіні (0 = дуже чітко)
    ///   - offset: сила обводки (чим більше — тим товстіше)
    ///   - steps: кількість “кіл” (1..3 зазвичай)
    func shadowOutline(
        color: Color,
        radius: CGFloat = 0,
        offset: CGFloat = 2,
        steps: Int = 1
    ) -> some View {
        modifier(ShadowOutlineModifier(color: color, radius: radius, offset: offset, steps: steps))
    }
}

private struct ShadowOutlineModifier: ViewModifier {
    let color: Color
    let radius: CGFloat
    let offset: CGFloat
    let steps: Int

    func body(content: Content) -> some View {
        var view = AnyView(content)

        for step in 1...max(1, steps) {
            let o = offset * CGFloat(step)

            view = AnyView(
                view
                    .shadow(color: color, radius: radius, x:  o, y:  0)
                    .shadow(color: color, radius: radius, x: -o, y:  0)
                    .shadow(color: color, radius: radius, x:  0, y:  o)
                    .shadow(color: color, radius: radius, x:  0, y: -o)
                    .shadow(color: color, radius: radius, x:  o, y:  o)
                    .shadow(color: color, radius: radius, x:  o, y: -o)
                    .shadow(color: color, radius: radius, x: -o, y:  o)
                    .shadow(color: color, radius: radius, x: -o, y: -o)
            )
        }

        return view
    }
}
