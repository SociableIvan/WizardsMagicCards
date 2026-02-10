//
//  IntroductionViewModel.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 10.02.2026.
//

import SwiftUI
import Combine

@MainActor
final class IntroductionViewModel: ObservableObject {

    enum Step: Int, CaseIterable {
        case name = 0
        case gender
        case birthday
        case job
        case materialStatus

        var title: String {
            switch self {
            case .name: return "What's your name?"
            case .gender: return "What is your gender?"
            case .birthday: return "When is your birthday?"
            case .job: return "What is your job?"
            case .materialStatus: return "Material status"
            }
        }
    }

    @Published var currentPage: Step = .name

    @Published var inputedName: String = ""
    @Published var inputedJob: String = ""
    @Published var selectedGender: Gender = .male
    @Published var selectedBirthday: Date = .now
    @Published var showBirthdayPicker: Bool = false
    @Published var selectedMaterialStatus: MaterialStatus? = nil

    // MARK: - Outputs

    var title: String { currentPage.title }

    var isNextEnabled: Bool {
        switch currentPage {
        case .name: return !inputedName.isEmpty
        case .gender: return true
        case .birthday: return true
        case .job: return !inputedJob.isEmpty
        case .materialStatus: return selectedMaterialStatus != nil
        }
    }

    // Date parts (як у тебе було)
    var dayString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[0] }
    var monthString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[1] }
    var yearString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[2] }

    // MARK: - Private

    private var dateFormatter: DateFormatter {
        let df = DateFormatter()
        df.locale = .current
        df.timeZone = .current
        df.dateFormat = "dd.MM.yyyy"
        return df
    }

    // MARK: - Actions

    func onNameChanged(_ value: String) {
        let lettersOnly = value.filter { $0.isLetter }
        let limited = String(lettersOnly.prefix(15))
        if limited != inputedName { inputedName = limited }
    }

    func onJobChanged(_ value: String) {
        let lettersOnly = value.filter { $0.isLetter }
        let limited = String(lettersOnly.prefix(15))
        if limited != inputedJob { inputedJob = limited }
    }

    func openBirthdayPicker() {
        withAnimation(.easeInOut(duration: 0.25)) { showBirthdayPicker = true }
    }

    func closeBirthdayPicker() {
        withAnimation(.easeInOut(duration: 0.25)) { showBirthdayPicker = false }
    }

    func selectMaterialStatus(_ status: MaterialStatus, scrollToFinish: () -> Void) {
        selectedMaterialStatus = status
        withAnimation(.easeInOut(duration: 0.35)) { scrollToFinish() }
    }

    func goNext(using session: UserSession) {
        switch currentPage {
        case .name:
            session.updateName(inputedName)
        case .gender:
            session.updateGender(selectedGender)
        case .birthday:
            session.updateBirthday(selectedBirthday)
        case .job:
            session.updateJob(inputedJob)
        case .materialStatus:
            break
        }

        guard let next = Step(rawValue: currentPage.rawValue + 1) else { return }
        withAnimation(.easeInOut(duration: 0.35)) { currentPage = next }
    }
}
