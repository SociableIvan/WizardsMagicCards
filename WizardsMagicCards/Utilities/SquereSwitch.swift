//
//  SquereSwitch.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct SquereSwitch: View {
    @Binding var isOn: Bool

    var height: CGFloat = 45
    var width: CGFloat = 90

    private var knobSize: CGFloat { height - 5 }
    private var padding: CGFloat { (height - knobSize) / 2 }

    var body: some View {
            Button {
                withAnimation(.spring(response: 0.22, dampingFraction: 0.85)) {
                    isOn.toggle()
                }
            } label: {
                ZStack {
                    
                    Rectangle()
                        .fill(Color.customScrollViewThumb)
                        .frame(width: width, height: height)

                    HStack {
                        if isOn {
                            Rectangle()
                                .fill(.white)
                                .frame(width: knobSize, height: knobSize)
                                .padding(padding)

                            Spacer(minLength: 0)
                        } else {
                            Spacer(minLength: 0)

                            Rectangle()
                                .fill(.white)
                                .frame(width: knobSize, height: knobSize)
                                .padding(padding)
                        }
                    }
                    .frame(width: width, height: height)
                    .zIndex(0)

                    
                    HStack {
                        Text("ON")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.custom("Montserrat-ExtraBold", size: 12))
                            .padding(.leading, 6)
                            .foregroundColor(.green)

                        Text("OFF")
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .font(.custom("Montserrat-ExtraBold", size: 12))
                            .padding(.trailing, 3)
                            .foregroundColor(.red)
                    }
                    .padding(.horizontal, 8)
                    .frame(width: width, height: height)
                    .zIndex(1)
                }
                .frame(width: width, height: height)
            }
            .buttonStyle(.plain)
        }
}

#Preview {
    SquereSwitch(isOn: .constant(false))
    SquereSwitch(isOn: .constant(true))
}

