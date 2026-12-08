//
//  OnboardingView.swift
//  FitCheck
//
//  Created by Dafa Riski on 08/12/26.
//

import SwiftUI

struct OnboardingView: View {    
    var body: some View {
        VStack(alignment: .leading) {
            VStack(alignment: .leading, spacing: 10) {
                Text("FITCHECK · 100% OFFLINE STYLIST")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.appAccentPrimary)
                
                VStack(alignment: .leading, spacing: 18) {
                    Text("Your Closet,\nUnlocked.")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.appTextPrimary)
                    
                    Text("Zero chores. Instant cutouts & color-matched outfits in under 60 seconds.")
                        .font(.subheadline.weight(.regular))
                        .foregroundStyle(.appTextSecondary)
                }
            }
            
            ZStack {
                HStack {
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(.white)
                        
                        Image("college-sample")
                            .resizable()
                            .scaledToFit()
                            .rotationEffect(.degrees(-8))
                            .offset(x: 10, y: 30)
                            .frame(width: 160)
                        
                        Text("COLLEGE · 94%")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.appSemanticSuccess)
                            .padding()
                    }
                    .frame(width: 180, height: 224)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(.appBorderHairline, lineWidth: 1)
                    )
                    .rotationEffect(.degrees(8))
                    .introPop(delay: 0.8)
                    
                    
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(.white)
                        
                        Image("work-sample")
                            .resizable()
                            .scaledToFit()
                            .rotationEffect(.degrees(6))
                            .offset(x: 10, y: 30)
                            .frame(width: 160)
                        
                        Text("WORK · 92%")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.appTextPrimary)
                            .padding()
                    }
                    .frame(width: 180, height: 224)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(.appBorderHairline, lineWidth: 1)
                    )
                    .rotationEffect(.degrees(-3))
                    .offset(x: 10, y: 00)
                    .introPop(delay: 1.0)
                }
                
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.white)
                    
                    Image("hangout-sample")
                        .resizable()
                        .scaledToFit()
                        .offset(x: 10, y: 45)
                        .frame(width: 160)
                    
                    Text("COLLEGE · 94%")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.appAccentPrimary)
                        .padding()
                }
                .frame(width: 180, height: 224)
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(.appAccentPrimary, lineWidth: 1)
                )
                .offset(x: 0, y: 108)
                .introPop(delay: 1.4)
            }
            .padding(.top, 32)
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(.appBgPrimary)
        .safeAreaInset(edge: .bottom) {
            VStack(spacing: 14) {
                Button {
                    
                } label: {
                    Text("Try Starter Capsule (Instant)")
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .buttonStyle(.plain)
                .padding(.vertical, 18)
                .background(.appAccentPrimary, in: Capsule())
                .foregroundStyle(.white)
                .font(.subheadline.weight(.semibold))
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                
                Button {
                    
                } label: {
                    Text("Import My Clothes (Up to 15)")
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .buttonStyle(.plain)
                .padding(.vertical, 18)
                .background(.white, in: Capsule())
                .foregroundStyle(.appTextPrimary)
                .font(.subheadline.weight(.semibold))
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                .overlay(
                    Capsule()
                        .stroke(.appBorderHairline, lineWidth: 1)
                )
                
                Text("18-piece starter capsule ready · Zero cloud account required")
                    .font(.footnote.weight(.regular))
                    .foregroundStyle(.appTextSecondary)
                
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    OnboardingView()
}
