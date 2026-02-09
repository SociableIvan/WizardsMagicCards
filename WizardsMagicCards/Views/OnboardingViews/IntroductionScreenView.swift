//
//  IntroductionScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 04.02.2026.
//


import SwiftUI

struct IntroductionScreenView: View {

    @EnvironmentObject private var session: UserSession

    @State private var currentPage: Step = .name

    // MARK: - State

    @State private var inputedName: String = ""
    @State private var inputedJob: String = ""
    @State private var selectedGender: Gender = .male
    @State private var selectedBirthday: Date = .now
    @State private var showBirthdayPicker = false
    @State private var selectedMaterialStatus: MaterialStatus? = nil

    private var dayString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[0] }
    private var monthString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[1] }
    private var yearString: String { dateFormatter.string(from: selectedBirthday).components(separatedBy: ".")[2] }

    private var dateFormatter: DateFormatter {
        let df = DateFormatter()
        df.locale = .current
        df.timeZone = .current
        df.dateFormat = "dd.MM.yyyy"
        return df
    }

    // MARK: - Body

    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                PageIndicatorView(currentPage: currentPage.rawValue)
                titleText
                Spacer()

                contentForCurrentPage
                    .transition(contentTransition)
                    .id(currentPage)

                Spacer()

                if currentPage != .materialStatus {
                        nextButton
                            .padding(.bottom, currentPage == .name ? 0 : 30)
                    }
            }

            if showBirthdayPicker {
                birthdayPickerOverlay
            }
        }
    }

    // MARK: - Title

    private var titleText: some View {
        Text(currentPage.title)
            .font(.jaini(.regular, size: 40))
            .foregroundColor(.white)
            .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
            .multilineTextAlignment(.center)
            .padding(.top, 10)
            .background(Color.clear)
            .animation(.easeInOut(duration: 0.25), value: currentPage)
    }

    // MARK: - Content Switch

    @ViewBuilder
    private var contentForCurrentPage: some View {
        switch currentPage {
        case .name:
            inputNameTextField
                .padding(.horizontal, 55)

        case .gender:
            chooseGender
                .padding(.horizontal, 33)

        case .birthday:
            birthdayDate

        case .job:
            inputJob
                .padding(.horizontal, 55)

        case .materialStatus:
            ScrollViewReader { proxy in
                ScrollView {
                    materialStatus(scrollProxy: proxy)

                    
                    OnboardingActionButton(title: "Finish") {
                        
                    }
                    .padding(.top, 20)
                    .id("nextButton")
                }
            }
        }
    }

    private var contentTransition: AnyTransition {
        .asymmetric(
            insertion: .move(edge: .trailing).combined(with: .opacity),
            removal: .move(edge: .leading).combined(with: .opacity)
        )
    }

    // MARK: - Buttons

    private var nextButton: some View {
        OnboardingActionButton(title: "NEXT") {
            goNext()
        }
        .disabled(!isNextEnabled)
        .opacity(isNextEnabled ? 1.0 : 0.55)
    }

    private var isNextEnabled: Bool {
        switch currentPage {
        case .name:
            return !inputedName.isEmpty
        case .gender:
            return true
        case .birthday:
            return true
        case .job:
            return !inputedJob.isEmpty
        case .materialStatus:
            return selectedMaterialStatus != nil
        }
    }
 
    private func goNext() {
       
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
        withAnimation(.easeInOut(duration: 0.35)) {
            currentPage = next
        }
    }
    
    // MARK: - Name

    private var inputNameTextField: some View {
        TextField(
            text: $inputedName,
            prompt: Text("Name")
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
        .textContentType(.name)
        .onChange(of: inputedName) { newValue in
            filterNameInput(newValue)
        }
    }

    private func filterNameInput(_ value: String) {
        let lettersOnly = value.filter { $0.isLetter }
        let limited = String(lettersOnly.prefix(15))
        if limited != inputedName {
            inputedName = limited
        }
    }
    
    private func filterJobInput(_ value: String) {
        let lettersOnly = value.filter { $0.isLetter }
        let limited = String(lettersOnly.prefix(15))
        if limited != inputedJob {
            inputedJob = limited
        }
    }

    // MARK: - Gender

    private var chooseGender: some View {
        HStack {
            selectableImageButton(
                title: "Man",
                isSelected: .constant(selectedGender == .male),
                selectedImage: "btn3",
                normalImage: "btn3gray",
                fontSize: 40
            ) {
                selectedGender = .male
            }

            Spacer()

            selectableImageButton(
                title: "Woman",
                isSelected: .constant(selectedGender == .female),
                selectedImage: "btn3",
                normalImage: "btn3gray",
                fontSize: 40
            ) {
                selectedGender = .female
            }
        }
    }

    // MARK: - Birthday

    private var birthdayDate: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(.thinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(
                            LinearGradient(
                                colors: [.cardInfoBorder, .customScrollViewThumb.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.customScrollViewThumb, lineWidth: 2)
                )

            HStack(spacing: 0) {
                dateItem(dayString)
                verticalSeparator
                dateItem(monthString)
                verticalSeparator
                dateItem(yearString)
            }
        }
        .frame(height: 46)
        .padding(.horizontal, 92)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.25)) {
                showBirthdayPicker = true
            }
        }
    }

    private func dateItem(_ text: String) -> some View {
        Text(text)
            .font(.jaini(.regular, size: 25))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .multilineTextAlignment(.center)
    }

    private var verticalSeparator: some View {
        Rectangle()
            .fill(Color.white)
            .frame(width: 1, height: 36)
    }

    private var birthdayPickerOverlay: some View {
        ZStack {
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea()
                .overlay(Color.black.opacity(0.2))
                .onTapGesture { closePicker() }

            VStack {
                Spacer()

                VStack(spacing: 16) {
                    Text("Select your birthday")
                        .font(.jaini(.regular, size: 28))
                        .foregroundColor(.white)

                    DatePicker(
                        "",
                        selection: $selectedBirthday,
                        in: ...Date(),
                        displayedComponents: .date
                    )
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                    .colorScheme(.dark)

                    OnboardingActionButton(title: "DONE") {
                        closePicker()
                    }
                }
                .padding(.vertical, 20)
                .padding(.horizontal, 16)
                .background(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.18), lineWidth: 1)
                )
                .cornerRadius(20)
                .padding(.horizontal, 12)
                .padding(.bottom, 18)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }

    private func closePicker() {
        withAnimation(.easeInOut(duration: 0.25)) {
            showBirthdayPicker = false
        }
    }

    // MARK: - Job

    private var inputJob: some View {
        TextField(
            text: $inputedJob,
            prompt: Text("Your job")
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
        .onChange(of: inputedJob) { newValue in
            filterJobInput(newValue)
        }
    }

    // MARK: - Material Status

    private func materialStatus(scrollProxy: ScrollViewProxy) -> some View {
        VStack(spacing: 5) {
            ForEach(MaterialStatus.allCases, id: \.self) { status in
                selectableImageButton(
                    title: status.title,
                    isSelected: .constant(selectedMaterialStatus == status),
                    selectedImage: "btn2",
                    normalImage: "btn2gray"
                ) {
                    selectedMaterialStatus = status
                    withAnimation(.easeInOut(duration: 0.35)) {
                        scrollProxy.scrollTo("nextButton", anchor: .bottom)
                    }
                }
            }
        }
        .padding(.horizontal, 77)
        .padding(.top, 20)
    }
}

// MARK: - Steps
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
