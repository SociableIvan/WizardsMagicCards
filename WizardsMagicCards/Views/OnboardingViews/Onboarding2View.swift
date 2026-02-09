//
//  Onboarding2View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 03.02.2026.
//

import SwiftUI

struct Onboarding2View: View {
    
    @Binding var selected: Onboarding2Option?

    
    var body: some View {
        VStack(spacing: 0) {            
            Text("How familiar are you\nwith taro?")
                .multilineTextAlignment(.center)
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
                .padding(.bottom, 10)
            
            
            VStack(spacing: 3) {
                HStack {
                    Text("i...")
                        .font(.jaini(.regular, size: 30))
                        .foregroundColor(.white)
                        .shadowOutline(color: .red, radius: 0.1, offset: 0.3, steps: 1)
                    Spacer()
                }
                       
                ForEach(Onboarding2Option.allCases, id: \.self) { option in
                    selectableImageButton(
                        title: option.title,
                        isSelected: .constant(selected == option),
                        selectedImage: "btn2",
                        normalImage: "btn2gray",
                        fontSize: option.fontSize
                    ) {
                        selected = option
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 77)
            .padding(.bottom, 20)
        }
    }
    
    
}

//#Preview {
//    Onboarding2View()
//}


enum Onboarding2Option: CaseIterable, Hashable {
    case experienced
    case average
    case studying
    case newbie

    var title: String {
        switch self {
        case .experienced: return "Experienced"
        case .average: return "With an average level"
        case .studying: return "I'm studying"
        case .newbie: return "Newbie in tarot"
        }
    }

    var fontSize: CGFloat {
        switch self {
        case .average: return 20
        default: return 27
        }
    }
}
