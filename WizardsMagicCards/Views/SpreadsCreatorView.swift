//
//  SpreadsCreatorView.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//
import SwiftUI

struct SpreadsCreatorView: View {
    
    @EnvironmentObject private var session: UserSession
    
    let title: String
    let layout: SpreadLayout
    
    private var spreadID: String { "\(layout.id)|\(title)" }
    private var isFavorite: Bool { session.isFavorite(spreadID: spreadID) }
    
//    var body: some View {
//        ZStack {
//            spreadItemBackGound
//
//            VStack(spacing: 12) {
//                header
//                layoutView
//            }
//            .padding(.horizontal, 7)
//            .padding(.top, 10)
//            .padding(.bottom, 20)
//        }
//        .frame(width: 163, alignment: .top)
//        .fixedSize(horizontal: false, vertical: true)
//    }
//    
//    @ViewBuilder
//        private var layoutView: some View {
//            switch layout {
//            case .crossed:
//                crossedSpreadsView
//            case .balanced:
//                balancedSpreadsView
//            case .linear:
//                linearSpreadsView
//            case .fiveCardCrosseds:
//                fiveCardCrossedsSpreadsView
//            case .sevenCardSpreads:
//                sevenCardSpreadsView
//            case .nineCardSpreads:
//                nineCardSpreadsView
//            case .dreamMessages:
//                dreamMessagesSpreadsView
//            case .dreamMirror:
//                dreamMirrorSpreadsView
//            case .newYear:
//                newYearSpreadsView
//            }
//        }
//    
//    private var header: some View {
//        HStack {
//            Text(title)
//                .font(.jaini(.regular, size: 18))
//                .foregroundColor(.white)
//
//            Spacer()
//            
//            Button { } label: {
////                Image("hurtIconPurple")
//                Image("hurtGrayIcon")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 15)
//            }
//        }
//    }
//    
//    private var choosIcon: some View {
//        Button {
//            
//        } label: {
//            Image("hurtIconPurple")
//                .resizable()
//                .scaledToFit()
//                .frame(width: 18)
//        }
//    }
//    
//    private var spreadItemBackGound: some View {
//        RoundedRectangle(cornerRadius: 10)
//            .fill(.ultraThinMaterial).opacity(0.8)
////            .fill(.ultraThinMaterial).opacity(0.5)
//            .overlay(
//                RoundedRectangle(cornerRadius: 10)
////                    .fill(Color.cardInfoBackground.opacity(0.75))
//                    .fill(Color.black.opacity(0.5))
//            )
//            .overlay(
//                RoundedRectangle(cornerRadius: 10)
//                    .stroke(
//                        Color(.lightGray),
//                        lineWidth: 2
//                    )
//            )
//    }
    
    
    
    var body: some View {
            ZStack {
                spreadItemBackGound(isFavorite: isFavorite)

                VStack(spacing: 12) {
                    header(isFavorite: isFavorite)
                    layoutView
                }
                .padding(.horizontal, 7)
                .padding(.top, 10)
                .padding(.bottom, 20)
            }
            .frame(width: 163, alignment: .top)
            .fixedSize(horizontal: false, vertical: true)
        }

        private func header(isFavorite: Bool) -> some View {
            HStack {
                Text(title)
                    .font(.jaini(.regular, size: 18))
                    .foregroundColor(.white)

                Spacer()

                Button {
                    session.toggleFavorite(spreadID: spreadID)
                } label: {
                    Image(isFavorite ? "hurtIconPurple" : "hurtGrayIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 15)
                }
                .buttonStyle(.plain)
            }
        }

        private func spreadItemBackGound(isFavorite: Bool) -> some View {
            RoundedRectangle(cornerRadius: 10)
                .fill(.ultraThinMaterial)
                .opacity(isFavorite ? 0.5 : 0.8)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(isFavorite ? Color.cardInfoBackground.opacity(0.75)
                                         : Color.black.opacity(0.5))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(isFavorite ? Color.violetCustom : Color(.lightGray),
                                lineWidth: 2)
                )
        }

        @ViewBuilder
        private var layoutView: some View {
            switch layout {
            case .crossed: crossedSpreadsView
            case .balanced: balancedSpreadsView
            case .linear: linearSpreadsView
            case .fiveCardCrosseds: fiveCardCrossedsSpreadsView
            case .sevenCardSpreads: sevenCardSpreadsView
            case .nineCardSpreads: nineCardSpreadsView
            case .dreamMessages: dreamMessagesSpreadsView
            case .dreamMirror: dreamMirrorSpreadsView
            case .newYear: newYearSpreadsView
            }
        }
    
    
    
    
    
    
    private var dreamMessagesSpreadsView: some View {
        VStack {
            HStack(spacing: -15) {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(-45), anchor: .bottomTrailing)
                        .padding(.top, 10)
                    
                    Image("spreadNumbers2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.top, 45)
                        .padding(.trailing, 25)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(-20), anchor: .bottomTrailing)
                    
                    Image("spreadNumbers3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.top, 10)
                        .padding(.trailing, 14)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(20), anchor: .bottomLeading)
                    
                    Image("spreadNumbers4")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.top, 10)
                        .padding(.leading, 14)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(45), anchor: .bottomLeading)
                        .padding(.top, 10)
                    
                    Image("spreadNumbers5")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.top, 45)
                        .padding(.leading, 25)
                }
            }
            
            
            ZStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                    .padding(.top, 15)
                
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.top, 15)
            }
        }
        .padding(.bottom, 25)
    }
    
    private var dreamMirrorSpreadsView: some View {
        HStack(spacing: 5) {
            VStack {
                Image("spreadNumbers1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("spreadNumbers2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
            VStack {
                Image("spreadNumbers3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("spreadNumbers4")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
            VStack {
                Image("spreadNumbers5")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(90))
                    
                    Image("spreadNumbers7")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                
                Image("spreadNumbers6")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
                
            }
            .padding(.horizontal, 16)
        }
        .padding(.vertical, 6)
    }
    
    private var newYearSpreadsView: some View {
        VStack {
            HStack {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            
            ZStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("spreadNumbers8")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
            
            HStack(spacing: 20) {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers6")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(90))
                    
                    Image("spreadNumbers5")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers7")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            
            Image("spreadNumbers4")
                .resizable()
                .scaledToFit()
                .frame(width: 11)
                .padding(.top, -3)
        }
    }
    
    private var fiveCardCrossedsSpreadsView: some View {
        VStack {
            ZStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("spreadNumbers3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
            HStack {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers4")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            ZStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
                
                Image("spreadNumbers5")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
        }
    }
    
    private var sevenCardSpreadsView: some View {
        HStack {
            VStack {
                VStack {
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                    
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                }
                
                VStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            VStack {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers5")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers6")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers7")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            VStack {
                VStack {
                    Image("spreadNumbers2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                    
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                }
                
                VStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers4")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
        }
    }
    
    private var nineCardSpreadsView: some View {
        VStack {
            HStack(spacing: 20) {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(-45))
                    
                    Image("spreadNumbers3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(45))
                    
                    Image("spreadNumbers9")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            
            HStack {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers4")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers8")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
            
            HStack(spacing: 20) {
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(45))
                    
                    Image("spreadNumbers5")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    
                    Image("spreadNumbers6")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
                
                ZStack {
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(-45))
                    
                    Image("spreadNumbers7")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                }
            }
            
        }
    }
    
    private var crossedSpreadsView: some View {
        VStack {
            HStack {
                Image("spreadNumbers2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
            ZStack {
                
                ZStack {
                    Image("spreadNumbers1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 11)
                        .padding(.trailing, 75)
                    
                    Image("cardSuit1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .rotationEffect(.degrees(90))
                }
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
            }
            
            Image("cardSuit1")
                .resizable()
                .scaledToFit()
                .frame(width: 30)
            
            HStack {
                Image("spreadNumbers3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
            }
            
        }
    }
    
    private var balancedSpreadsView: some View {
        VStack(spacing: 10) {
            VStack {
                Image("spreadNumbers1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 11)
                
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
            }
            
            
            HStack {
                HStack(spacing: 20) {
                    VStack {
                        Spacer()
                        Image("cardSuit1")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30)
                            .rotationEffect(.degrees(45), anchor: .bottomTrailing)
                    }
                    
                    VStack {
                        Spacer()
                        Image("spreadNumbers3")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 11)
                        
                    }
                }
                    
                    Spacer()
                
                HStack(spacing: 20) {
                    VStack {
                        Spacer()
                        Image("spreadNumbers2")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 11)
                        
                    }
                    
                    VStack {
                        Spacer()
                        Image("cardSuit1")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30)
                            .rotationEffect(.degrees(-45), anchor: .bottomLeading)
                    }
                }
            }
            Spacer()
        }
    }
    
    private var linearSpreadsView: some View {
        HStack {
            
            VStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 41)
                
                Image("spreadNumbers1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16)
            }
            
            VStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 41)
                
                Image("spreadNumbers2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16)
            }
            
            VStack {
                Image("cardSuit1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 41)
                
                Image("spreadNumbers2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16)
            }
        }
        .padding(.vertical, 32)
    }
}

#Preview {
    ZStack {
        Image("mainBGImage")
            .resizable()
            .ignoresSafeArea()
        
        SpreadsCreatorView(title: "DailyUS", layout: .dreamMirror)
    }
    
}
