//
//  Onboarding3View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 03.02.2026.
//

import SwiftUI

struct Onboarding3View: View {
    
    @Binding var selectedSuitImageName: String

    private let backs = ["cardSuit1", "cardSuit2", "cardSuit3"]

    @State private var selectedIndex: Int = 1

    var body: some View {
        VStack {
            Text("Which style do you prefer?")
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
                .multilineTextAlignment(.center)
            
            Spacer()
            
            ZStack {
                ForEach(backs.indices, id: \.self) { index in
                    cardView(imageName: backs[index], index: index)
                }
            }
            .frame(height: 450)
            .contentShape(Rectangle())
            .gesture(dragGesture)
            
            Spacer()
        }
    }

    // MARK: - Card

    private func cardView(imageName: String, index: Int) -> some View {
        let rel = relativePosition(of: index)
        
        let centerHeight: CGFloat = 447
        let sideScale: CGFloat = 0.9

        return Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(height: centerHeight)
                .scaleEffect(rel == 0 ? 1.0 : sideScale, anchor: .center)
                .opacity(rel > 1 ? 0 : 1)
                .offset(x: xOffset(for: rel), y: rel == 0 ? 0 : 18)
                .zIndex(rel == 0 ? 10 : 1)
                .animation(.spring(response: 0.35, dampingFraction: 0.85), value: selectedIndex)
    }

    private func relativePosition(of index: Int) -> Int {
        let rel = index - selectedIndex
        return abs(rel) > 1 ? 2 : rel
    }

    private func xOffset(for rel: Int) -> CGFloat {
        switch rel {
        case -1: return -200
        case  0: return 0
        case  1: return 200
        default: return 0
        }
    }

    // MARK: - Gesture

    private var dragGesture: some Gesture {
        DragGesture(minimumDistance: 12)
            .onEnded { value in
                let threshold: CGFloat = 50

                if value.translation.width <= -threshold {
                    
                    selectNext()
                } else if value.translation.width >= threshold {
                   
                    selectPrev()
                }
            }
    }

//    private func selectNext() {
//        guard selectedIndex < backs.count - 1 else { return }
//        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
//            selectedIndex += 1
//        }
//    }
//
//    private func selectPrev() {
//        guard selectedIndex > 0 else { return }
//        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
//            selectedIndex -= 1
//        }
//    }
    private func syncBinding() {
            selectedSuitImageName = backs[selectedIndex]
        }

    private func selectNext() {
        guard selectedIndex < backs.count - 1 else { return }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            selectedIndex += 1
        }
        syncBinding()
    }

    private func selectPrev() {
        guard selectedIndex > 0 else { return }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            selectedIndex -= 1
        }
        syncBinding()
    }
}

//#Preview {
//    ZStack {
//        Color.black.ignoresSafeArea()
//        Onboarding3View()
//    }
//}
