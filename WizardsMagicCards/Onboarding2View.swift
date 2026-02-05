//
//  Onboarding2View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 03.02.2026.
//

import SwiftUI

struct Onboarding2View: View {
    
    @State private var button1 = false
    @State private var button2 = false
    @State private var button3 = false
    @State private var button4 = false

    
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
                       
                selectableImageButton(title: "Experienced", isSelected: $button1, selectedImage: "btn2", normalImage: "btn2gray") {}
                selectableImageButton(title: "With an average level", isSelected: $button2, selectedImage: "btn2", normalImage: "btn2gray", fontSize: 20) {}
                selectableImageButton(title: "I'm studying", isSelected: $button3, selectedImage: "btn2", normalImage: "btn2gray") {}
                selectableImageButton(title: "Newbie in tarot", isSelected: $button4, selectedImage: "btn2", normalImage: "btn2gray") {}
                
                Spacer()
            }
            .padding(.horizontal, 77)
            .padding(.bottom, 20)
        }
    }
    
    
}

#Preview {
    Onboarding2View()
}
