//
//  Onboarding1View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

struct Onboarding1View: View {
    
    @Binding var selected: Set<Onboarding1Option>

    var body: some View {
        VStack {
            Text("What brought you to us?")
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
                
            Spacer()
            
            VStack(spacing: 3) {
                HStack {
                    Text("i want...")
                        .font(.jaini(.regular, size: 30))
                        .foregroundColor(.white)
                        .shadowOutline(color: .red, radius: 0.1, offset: 0.3, steps: 1)
                    Spacer()
                }
                       
                ForEach(Onboarding1Option.allCases, id: \.self) { option in
                                    let isSelected = selected.contains(option)

                                    selectableImageButton(
                                        title: option.title,
                                        isSelected: .constant(isSelected),
                                        selectedImage: "btn2",
                                        normalImage: "btn2gray",
                                        fontSize: option.fontSize
                                    ) {
                                        toggle(option)
                                    }
                                }
                            }
            .padding(.horizontal, 77)
            .padding(.bottom, 20)
        }
    }
    
    private func toggle(_ option: Onboarding1Option) {
        if selected.contains(option) {
            selected.remove(option)
        } else {
            selected.insert(option)
        }
    }
    
}

//#Preview {
//    Onboarding1View(selected: Onboarding1Option.searchAnswers)
//}

enum Onboarding1Option: CaseIterable, Hashable {
    case learnTarot
    case searchAnswers
    case developIntuition
    case spiritualGuidance
    case increaseAwareness
    case haveFun

    var title: String {
        switch self {
        case .learnTarot: return "Learn Tarot"
        case .searchAnswers: return "Search for answers"
        case .developIntuition: return "Develop intuition"
        case .spiritualGuidance: return "Find Spiritual\n Guidance"
        case .increaseAwareness: return "Increase Self\nAwareness"
        case .haveFun: return "Have fun"
        }
    }

    var fontSize: CGFloat {
        switch self {
        case .spiritualGuidance, .increaseAwareness: return 20
        default: return 27
        }
    }
}
