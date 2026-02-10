//
//  BirthdayPickerSheet.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//
import SwiftUI

private struct BirthdayPickerSheet: View {
    
    let maxDate: Date
    @Binding var selectedDate: Date
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text("Select your birthday")
                .font(.jaini(.regular, size: 28))
                .foregroundColor(.white)
                .padding(.top, 8)

            DatePicker(
                "",
                selection: $selectedDate,
                in: ...maxDate,
                displayedComponents: .date
            )
            .datePickerStyle(.wheel)
            .labelsHidden()

            OnboardingActionButton(title: "DONE") {
                dismiss()
            }
            .padding(.bottom, 10)
        }
        .padding(.horizontal, 20)
        .background(

        )
    }
}
