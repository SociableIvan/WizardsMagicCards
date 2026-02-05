//
//  Onboarding1View.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

struct Onboarding1View: View {
    
    @State private var s1 = false
    @State private var s2 = false
    @State private var s3 = false
    @State private var s4 = false
    @State private var s5 = false
    @State private var s6 = false

    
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
                       
                selectableImageButton(title: "Learn Tarot", isSelected: $s1, selectedImage: "btn2", normalImage: "btn2gray") {
                    
                }
                selectableImageButton(title: "Search for answers", isSelected: $s2, selectedImage: "btn2", normalImage: "btn2gray") {
                    
                }
                selectableImageButton(title: "Develop intuition", isSelected: $s3, selectedImage: "btn2", normalImage: "btn2gray") {
                    
                }
                selectableImageButton(title: "Find Spiritual\n Guidance", isSelected: $s4, selectedImage: "btn2", normalImage: "btn2gray", fontSize: 20) {
                    
                }
                selectableImageButton(title: "Increase Self\nAwareness", isSelected: $s5, selectedImage: "btn2", normalImage: "btn2gray", fontSize: 20) {
                    
                }
                selectableImageButton(title: "Have fun", isSelected: $s6, selectedImage: "btn2", normalImage: "btn2gray") {
                    
                }
                }
            .padding(.horizontal, 77)
            .padding(.bottom, 20)
        }
    }
    
    
}

#Preview {
    Onboarding1View()
}


