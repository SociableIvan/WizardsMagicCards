//
//  IntroductionScreenView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 04.02.2026.
//

import SwiftUI

struct IntroductionScreenView: View {

    @EnvironmentObject private var session: UserSession
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    @StateObject private var vm = IntroductionViewModel()

    var body: some View {
        ZStack {
            Image("mainBGImage")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                PageIndicatorView(currentPage: vm.currentPage.rawValue)
                titleText
                Spacer()

                contentForCurrentPage
                    .transition(contentTransition)
                    .id(vm.currentPage)

                Spacer()

                if vm.currentPage != .materialStatus {
                    nextButton
                        .padding(.bottom, vm.currentPage == .name ? 0 : 30)
                }
            }

            if vm.showBirthdayPicker {
                birthdayPickerOverlay
            }
        }
    }

    private var titleText: some View {
        Text(vm.title)
            .font(.jaini(.regular, size: 40))
            .foregroundColor(.white)
            .shadowOutline(color: .violetCustom, radius: 0.1, offset: 0.6, steps: 1)
            .multilineTextAlignment(.center)
            .padding(.top, 10)
            .background(Color.clear)
            .animation(.easeInOut(duration: 0.25), value: vm.currentPage)
    }

    @ViewBuilder
    private var contentForCurrentPage: some View {
        switch vm.currentPage {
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
                        hasSeenOnboarding = true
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

    private var nextButton: some View {
        OnboardingActionButton(title: "NEXT") {
            vm.goNext(using: session)
        }
        .disabled(!vm.isNextEnabled)
        .opacity(vm.isNextEnabled ? 1.0 : 0.55)
    }

    // MARK: - Name

    private var inputNameTextField: some View {
        TextField(
            text: $vm.inputedName,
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
        .onChange(of: vm.inputedName) { vm.onNameChanged($0) }
    }

    // MARK: - Gender

    private var chooseGender: some View {
        HStack {
            selectableImageButton(
                title: "Man",
                isSelected: .constant(vm.selectedGender == .male),
                selectedImage: "btn3",
                normalImage: "btn3gray",
                fontSize: 40
            ) {
                vm.selectedGender = .male
            }

            Spacer()

            selectableImageButton(
                title: "Woman",
                isSelected: .constant(vm.selectedGender == .female),
                selectedImage: "btn3",
                normalImage: "btn3gray",
                fontSize: 40
            ) {
                vm.selectedGender = .female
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
                dateItem(vm.dayString)
                verticalSeparator
                dateItem(vm.monthString)
                verticalSeparator
                dateItem(vm.yearString)
            }
        }
        .frame(height: 46)
        .padding(.horizontal, 92)
        .contentShape(Rectangle())
        .onTapGesture { vm.openBirthdayPicker() }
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
                .onTapGesture { vm.closeBirthdayPicker() }

            VStack {
                Spacer()

                VStack(spacing: 16) {
                    Text("Select your birthday")
                        .font(.jaini(.regular, size: 28))
                        .foregroundColor(.white)

                    DatePicker(
                        "",
                        selection: $vm.selectedBirthday,
                        in: ...Date(),
                        displayedComponents: .date
                    )
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                    .colorScheme(.dark)

                    OnboardingActionButton(title: "DONE") {
                        vm.closeBirthdayPicker()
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
                .transition(AnyTransition.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }

    // MARK: - Job

    private var inputJob: some View {
        TextField(
            text: $vm.inputedJob,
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
        .onChange(of: vm.inputedJob) { vm.onJobChanged($0) }
    }

    // MARK: - Material Status

    private func materialStatus(scrollProxy: ScrollViewProxy) -> some View {
        VStack(spacing: 5) {
            ForEach(MaterialStatus.allCases, id: \.self) { status in
                selectableImageButton(
                    title: status.title,
                    isSelected: .constant(vm.selectedMaterialStatus == status),
                    selectedImage: "btn2",
                    normalImage: "btn2gray"
                ) {
                    vm.selectMaterialStatus(status, scrollToFinish: {
                        scrollProxy.scrollTo("nextButton", anchor: .bottom)
                    })
                }
            }
        }
        .padding(.horizontal, 77)
        .padding(.top, 20)
    }
}
