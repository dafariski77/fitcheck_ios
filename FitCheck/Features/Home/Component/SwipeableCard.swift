import SwiftUI
import UIKit

struct OutfitCard: Identifiable, Equatable {
    let id = UUID()
    let occasion: String
    let matchScore: Int
    let imageName: String
}

enum HapticsManager {
    static func lightTick() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
}

extension Color {
    static let sagePine = Color(red: 0.25, green: 0.45, blue: 0.34)
    static let oxblood = Color(red: 0.45, green: 0.12, blue: 0.16)
}

struct SwipeableCardStackView: View {
    @State private var deck: [OutfitCard] = [
        OutfitCard(occasion: "COLLEGE", matchScore: 94, imageName: "hangout-sample"),
        OutfitCard(occasion: "WORK", matchScore: 91, imageName: "work-sample"),
        OutfitCard(occasion: "HANGOUT", matchScore: 96, imageName: "hangout-sample")
    ]
    
    @State private var dragOffset: CGSize = .zero
    @State private var didTriggerThresholdHaptic = false
    
    private let swipeThreshold: CGFloat = 110
    
    var body: some View {
        ZStack {
            if deck.isEmpty {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.white)
                    
                    Button {
                        withAnimation(.spring()) {
                            deck = [
                                OutfitCard(occasion: "COLLEGE", matchScore: 94, imageName: "hangout-sample"),
                                OutfitCard(occasion: "WORK", matchScore: 91, imageName: "work-sample"),
                                OutfitCard(occasion: "HANGOUT", matchScore: 96, imageName: "hangout-sample")
                            ]
                        }
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: "arrow.clockwise")
                            
                            Text("Reset Stack")
                        }
                    }
                    .buttonStyle(.plain)
                }
                
            } else {
                let visibleCards = Array(deck.prefix(3).enumerated()).reversed()
                
                ForEach(visibleCards, id: \.element.id) { index, card in
                    let isTopCard = index == 0
                    let dragProgress = min(abs(dragOffset.width) / swipeThreshold, 1.0)
                    
                    let baseScale = 1.0 - (CGFloat(index) * 0.04)
                    let scale = isTopCard ? 1.0 : baseScale + (0.04 * dragProgress)
                    let baseY = CGFloat(index) * 14
                    let yOffset = isTopCard ? 0 : baseY - (14 * dragProgress)
                    
                    SwipeCardView(
                        card: card,
                        dragX: isTopCard ? dragOffset.width : 0,
                        swipeThreshold: swipeThreshold
                    )
                    .scaleEffect(scale)
                    .opacity(1.0 - (Double(index) * 0.15))
                    .offset(
                        x: isTopCard ? dragOffset.width : 0,
                        y: isTopCard ? (dragOffset.height * 0.25) + yOffset : yOffset
                    )
                    .rotationEffect(
                        isTopCard ? Angle.degrees(Double(dragOffset.width / 18)) : .zero,
                        anchor: .bottom
                    )
                    .zIndex(Double(3 - index))
                    .allowsHitTesting(isTopCard)
                    .gesture(isTopCard ? swipeGesture : nil)
                }
            }
        }
        .frame(width: .infinity, height: 480)
    }
    
    private var swipeGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                dragOffset = value.translation
                let crossed = abs(value.translation.width) >= swipeThreshold
                
                if crossed && !didTriggerThresholdHaptic {
                    HapticsManager.lightTick()
                    didTriggerThresholdHaptic = true
                } else if !crossed && didTriggerThresholdHaptic {
                    didTriggerThresholdHaptic = false
                }
            }
            .onEnded { value in
                let dx = value.translation.width
                didTriggerThresholdHaptic = false
                
                if abs(dx) > swipeThreshold {
                    let isWear = dx > 0
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        dragOffset = CGSize(width: isWear ? 500 : -500, height: 40)
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) {
                        dragOffset = .zero
                        if isWear {
                            wearOutfit()
                        } else {
                            passOutfit()
                        }
                    }
                } else {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.72)) {
                        dragOffset = .zero
                    }
                }
            }
    }
    
    private func wearOutfit() {
        guard !deck.isEmpty else { return }
        deck.removeFirst()
    }
    
    private func passOutfit() {
        guard !deck.isEmpty else { return }
        deck.removeFirst()
    }
}

struct SwipeCardView: View {
    let card: OutfitCard
    let dragX: CGFloat
    let swipeThreshold: CGFloat
    
    private var wearOpacity: Double {
        dragX > 0 ? min(Double(dragX / swipeThreshold), 1.0) : 0
    }
    
    private var passOpacity: Double {
        dragX < 0 ? min(Double(abs(dragX) / swipeThreshold), 1.0) : 0
    }
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 24)
                .fill(.white)
            
            Image(card.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 240)
                .offset(x: 30, y: 70)
            
            HStack {
                stampBadge(title: "WEAR", color: .sagePine, rotation: -12)
                    .opacity(wearOpacity)
                
                Spacer()
                
                stampBadge(title: "PASS", color: .oxblood, rotation: 12)
                    .opacity(passOpacity)
            }
            .padding(.horizontal, 24)
            .padding(.top, 56)
            
            VStack {
                Spacer()
                
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("College")
                            .padding(.horizontal)
                            .padding(.vertical, 5)
                            .font(.subheadline.weight(.medium))
                            .background(.white, in: Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(.appBorderHairline, lineWidth: 2)
                            )
                        
                        Text("94% HARMONY")
                            .padding(.horizontal)
                            .padding(.vertical, 5)
                            .font(.subheadline.bold())
                            .background(.appSemanticSuccess, in: RoundedRectangle(cornerRadius: 10))
                            .foregroundStyle(.white)
                    }
                    
                    Text("Espresso + Butter Yellow · Add Oxblood Bag for Hangout")
                        .font(.headline.weight(.medium))
                        .foregroundStyle(.appTextPrimary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .background(.appBgSurface, in: RoundedRectangle(cornerRadius: 18))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(.appBorderHairline, lineWidth: 2)
                )
                .padding(12)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 14, x: 0, y: 8)
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
    }
    
    private func stampBadge(title: String, color: Color, rotation: Double) -> some View {
        Text(title)
            .font(.title2.weight(.black))
            .tracking(2)
            .foregroundStyle(color)
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(color, lineWidth: 3)
            )
            .rotationEffect(.degrees(rotation))
    }
}
