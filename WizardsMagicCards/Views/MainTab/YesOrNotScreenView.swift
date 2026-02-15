//
//  YesOrNotScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI

struct YesOrNotScreenView: View {
    
    @EnvironmentObject private var session: UserSession
    
    var onBack: (() -> Void)? = nil

    @State private var inputedQuestion: String = ""
    @State private var wheelAngle: Double = 0
    @State private var isSpinning = false

    @State private var showResultToast = false
    @State private var resultText: String = ""
    
    private let wheelLabels: [String] = ["YES","NO","YES","NO","YES", "NO", "YES","NO"]
    private let segmentsCount = 8
    
    
    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                topBar
                inputQuestion
                    .padding(.horizontal, 45)
                
                Spacer(minLength: 10)
                
                weel
                    .padding(.horizontal, 20)
                
                Spacer()
                
                spinButton
                    .padding(.bottom, 30)
            }
            
            if showResultToast {
                ResultToastView(text: resultText)
                    .transition(.opacity)
                    .zIndex(999)
            }
        }
        
    }

    private var spinButton: some View {
        Button {
            spinWheel()
        } label: {
            ZStack {
                Image("btn2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200)

                Text(isSpinning ? "..." : "SPIN")
                    .font(.jaini(.regular, size: 35))
                    .foregroundColor(.white)
                    .offset(y: -4)
            }
        }
        .disabled(isSpinning)
        .opacity(isSpinning ? 0.7 : 1)
    }
    
    private var weel: some View {
        ZStack {
            ZStack {
                Image("weelDrum")
                    .resizable()
                    .scaledToFit()
                    .scaleEffect(1.2, anchor: .center)
                    .overlay(wheelTexts(radius: session.isSmallScreen ? 85 : 105, textRotationFix: true))
                    .rotationEffect(.degrees(wheelAngle))
                
                Image("weelCenter")
                    .resizable()
                    .scaledToFit()
                    .frame(width: session.isSmallScreen ? 65 : 80)
            }
            
            ZStack(alignment: .top) {
                Image("weelFrame")
                    .resizable()
                    .scaledToFit()
                    .offset(y: -7)
                
                Image("weelPick")
                    .resizable()
                    .scaledToFit()
                    .frame(width: session.isSmallScreen ? 40 : 60)
                    .padding(.top, -10)
            }
        }
    }
    
    private func wheelTexts(radius: CGFloat, textRotationFix: Bool) -> some View {
        ZStack {
            ForEach(0..<segmentsCount, id: \.self) { i in
                let step = 360.0 / Double(segmentsCount)
                let angle = -22.0 + (step * Double(i)) + step / 2

                Text(wheelLabels[i % wheelLabels.count])
                    .font(.jaini(.regular, size: 40))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.35), radius: 3, x: 0, y: 2)

                    .offset(y: -radius)
                    .rotationEffect(.degrees(angle))
                    .rotationEffect(.degrees(textRotationFix ? 90 : 0))
            }
        }
    }
    
    private var inputQuestion: some View {
        TextField(
            text: $inputedQuestion,
            prompt: Text("Your question")
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
        ) { }
        .font(.jaini(.regular, size: 40))
        .foregroundColor(.white)
        .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
        .shadow(color: .black, radius: 4, y: 4)
        .appTextFieldStyle()
        .multilineTextAlignment(.center)
        .submitLabel(.done)
        .keyboardType(.default)
        .textContentType(.jobTitle)
        .onChange(of: inputedQuestion) { newValue in
            filterQuestionInput(newValue)
        }
    }
    
    private var topBar: some View {
        VStack {
            ZStack {
                VStack(spacing: -10) {
                    Text("Yes or Not")
                }
                .multilineTextAlignment(.center)
                .font(.jaini(.regular, size: 40))
                .foregroundColor(.white)
                .offset(y: -4)
                .shadowOutline(
                    color: .violetCustom,
                    radius: 0.1,
                    offset: 0.5,
                    steps: 1
                )

                HStack {
                    BackButtonView {
                        onBack?()
                    }
                    .padding(.leading, 45)

                    Spacer()
                }
            }
        }
    }
    
    
    private func filterQuestionInput(_ value: String) {
        var result = ""
        var lastWasSpace = false

        for char in value {
            if char.isLetter {
                result.append(char)
                lastWasSpace = false
            } else if char == " " && !lastWasSpace {
                result.append(char)
                lastWasSpace = true
            } else if char == "?" {
                result.append(char)
                lastWasSpace = false
            }
        }

        let limited = String(result.prefix(30))

        if limited != inputedQuestion {
            inputedQuestion = limited
        }
    }
    
    private func spinWheel() {
        guard !isSpinning else { return }
        isSpinning = true

        let targetIndex = Int.random(in: 0..<segmentsCount)

        let step = 360.0 / Double(segmentsCount)
        let pointerAngle = -90.0

        let labelsBase = -22.0
        let segmentCenterAngle = labelsBase + (step * Double(targetIndex)) + step / 2

        let desiredRotation = normalize(pointerAngle - segmentCenterAngle)

        let fullSpins = Double(Int.random(in: 4...7)) * 360.0
        let finalAngle = fullSpins + desiredRotation

        withAnimation(.easeOut(duration: 4.0)) {
            wheelAngle += finalAngle
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
            let indexUnderPointer = indexForCurrentAngle()
            resultText = wheelLabels[indexUnderPointer]
            showToastForTwoSeconds()
            isSpinning = false
        }
    }
    
    private func indexForCurrentAngle() -> Int {
        let step = 360.0 / Double(segmentsCount)
        let pointerAngle = -90.0
        let labelsBase = -22.0
        let rot = normalize(wheelAngle)

        let neededCenter = normalize(pointerAngle - rot)

        let x = normalize(neededCenter - labelsBase)

        var idx = Int((x / step).rounded(.down))
        if idx >= segmentsCount { idx = segmentsCount - 1 }
        return idx
    }

    private func normalize(_ angle: Double) -> Double {
        var a = angle.truncatingRemainder(dividingBy: 360)
        if a < 0 { a += 360 }
        return a
    }

    private func showToastForTwoSeconds() {
        withAnimation(.easeInOut(duration: 0.2)) {
            showResultToast = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeInOut(duration: 0.2)) {
                showResultToast = false
            }
        }
    }
}

#Preview {
    YesOrNotScreenView()
        .environmentObject(UserSession())
}


private struct ResultToastView: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.jaini(.regular, size: 60))
            .foregroundColor(.white)
            .padding(.horizontal, 36)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.black.opacity(0.35))
                    )
            )
            .shadow(color: .black.opacity(0.4), radius: 10, x: 0, y: 6)
    }
}
