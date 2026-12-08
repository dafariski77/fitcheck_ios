//
//  OnboardingView.swift
//  FitCheck
//
//  Created by Dafa Riski on 08/12/26.
//

import SwiftUI

struct OnboardingView: View {
    @State private var isImportShow: Bool = false
    @State private var selectedPiece: Int?
    @State private var selectedTags: Set<String> = ["Hoodies"]
    
    let onFinish: () -> Void
    
    let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)
    let tags = ["Hoodies", "T-Shirts", "Jackets", "Sneakers", "Accessories", "Vintage"]
    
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
                    onFinish()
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
                    isImportShow = true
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
            .sheet(isPresented: $isImportShow) {
                VStack(alignment: .leading) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Digitizing 6 Pieces")
                            .font(.title.bold())
                            .foregroundStyle(.appTextPrimary)
                        
                        Text("ON-DEVICE VISION · 0.4s/ITEM · ZERO UPLOAD")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.appSemanticSuccess)
                    }
                    
                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(0..<6, id: \.self) { index in
                            VStack {
                                Image("sample-hoodie")
                                    .resizable()
                                    .scaledToFit()
                            }
                            .padding(.vertical, 6)
                            .frame(maxWidth: .infinity)
                            //                            .aspectRatio(1, contentMode: .fit)
                            .background(
                                selectedPiece == index ? .white : .appBgSurface,
                                in: RoundedRectangle(cornerRadius: 20
                                                    ))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(
                                        selectedPiece == index ? .appAccentPrimary : .appBorderHairline,
                                        lineWidth: 2
                                    )
                            )
                            .overlay(alignment: .topTrailing) {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundStyle(
                                        selectedPiece == index ? .appAccentPrimary : .appSemanticSuccess
                                    )
                                    .padding(6)
                            }
                            .onTapGesture {
                                withAnimation(.spring) {
                                    selectedPiece = index
                                }
                            }
                        }
                    }
                    .padding(.top, 14)
                    
                    VStack(alignment: .leading) {
                        Text("AI TAGGED: ESPRESSO ZIP HOODIE · TAP TO OVERRIDE")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(.appTextSecondary)
                        
                        FlowLayout(spacing: 10) {
                            ForEach(tags, id: \.self) { tag in
                                let isSelected = selectedTags.contains(tag)
                                
                                AppChip(title: tag, isSelected: isSelected) {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                                        if isSelected {
                                            selectedTags.remove(tag)
                                        } else {
                                            selectedTags.insert(tag)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.top, 10)
                    }
                    .padding()
                    .background(.white, in: RoundedRectangle(cornerRadius: 20))
                    .foregroundStyle(.appTextPrimary)
                    .font(.subheadline.weight(.semibold))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.appBorderHairline, lineWidth: 1)
                    )
                    .padding(.top, 10)
                    
                    Spacer()
                    
                    Button {
                        onFinish()
                    } label: {
                        Text("Save 6 Pieces to Closet")
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .buttonStyle(.plain)
                    .padding(.vertical, 18)
                    .background(.appAccentPrimary, in: Capsule())
                    .foregroundStyle(.white)
                    .font(.subheadline.weight(.semibold))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                }
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
                .presentationBackground(.appBgPrimary)
                .padding(.top, 20)
                .padding()
            }
        }
    }
}

#Preview {
    OnboardingView {
        print("")
    }
}
