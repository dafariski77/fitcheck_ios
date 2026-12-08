//
//  HomeView.swift
//  FitCheck
//
//  Created by Dafa Riski on 08/12/26.
//

import SwiftUI

struct HomeView: View {
    @State private var dragOffset: CGSize = .zero
    @State private var didTriggerThresholdHaptic = false
    @State private var selectedOccasion: String = "College"
    
    private let swipeThreshold: CGFloat = 110
    private let occasions = ["College", "Work", "Hangout", "Wildcard"]
    
    let baseScale = 1.0 - (CGFloat(1) * 0.04)
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .center) {
                Text("Today's Fit")
                    .font(.title.bold())
                    .foregroundStyle(.appTextPrimary)
                
                Spacer()
                
                Text("Mild · 21°C")
                    .padding(.horizontal)
                    .padding(.vertical, 4)
                    .font(.subheadline)
                    .background(.appBgSurface, in: Capsule())
                    .overlay(
                        Capsule()
                            .stroke(.appBorderHairline, lineWidth: 2)
                    )
            }
            
            SwipeableCardStackView()
            
            HStack(alignment: .center, spacing: 14) {
                Button {
                    
                } label: {
                    Image(systemName: "xmark")
                }
                .buttonStyle(.plain)
                .padding()
                .background(.appBgElevated, in: Circle())
                .overlay(
                    Circle()
                        .stroke(.appBorderHairline, lineWidth: 2)
                )
                
                Button {
                    
                } label: {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        
                        Text("Remix")
                    }
                    
                }
                .buttonStyle(.plain)
                .padding()
                .padding(.horizontal, 20)
                .background(.appBgSurface, in: Capsule())
                .foregroundStyle(.appTextPrimary)
                .overlay(
                    Capsule()
                        .stroke(.appBorderHairline, lineWidth: 2)
                )
                
                Button {
                    
                } label: {
                    Image(systemName: "checkmark")
                }
                .buttonStyle(.plain)
                .padding()
                .background(.appSemanticSuccess, in: Circle())
                .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.top, 16)
            
            HStack(spacing: 0) {
                ForEach(Array(occasions.enumerated()), id: \.element) { index, occasion in
                    AppChip(
                        title: occasion,
                        isSelected: selectedOccasion == occasion
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                            selectedOccasion = occasion
                        }
                    }
                    
                    if index < occasions.count - 1 {
                        Spacer(minLength: 4)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 14)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding()
        .background(.appBgPrimary)
    }
}

#Preview {
    HomeView()
}
