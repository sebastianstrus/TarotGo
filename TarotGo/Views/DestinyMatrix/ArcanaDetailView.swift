//
//  ArcanaDetailView.swift
//  TarotGo
//

import SwiftUI

/// Shows one arcana of the Destiny Matrix: artwork, name, number and keywords.
struct ArcanaDetailView: View {
    let card: TarotCard

    var body: some View {
        ZStack {
            Color.clear
                .background(AnimatedBackgroundView().ignoresSafeArea())

            ScrollView {
                VStack(spacing: 30) {
                    CardView(card: card)
                        .frame(maxWidth: 280)
                        .padding(.top, 20)

                    VStack(spacing: 12) {
                        Text(card.localizedName)
                            .font(AppTheme.serifFont(size: 32, weight: .light))
                            .foregroundStyle(AppTheme.goldGradient)
                            .multilineTextAlignment(.center)
                            .shadow(color: AppTheme.gold.opacity(0.3), radius: 8)

                        if let number = card.arcanaNumber {
                            Text("\(number)")
                                .font(.system(size: 16, weight: .light))
                                .foregroundColor(AppTheme.gold.opacity(0.9))
                        }
                    }

                    VStack(alignment: .leading, spacing: 15) {
                        Text(L10n.dictionaryKeywords)
                            .font(AppTheme.serifFont(size: 22, weight: .medium))
                            .foregroundStyle(AppTheme.goldGradient)

                        Text(card.localizedKeywords.joined(separator: " • "))
                            .font(.system(size: 15, weight: .light))
                            .foregroundColor(AppTheme.textPrimary)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(AppTheme.darkNavy.opacity(0.6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(AppTheme.gold.opacity(0.3), lineWidth: 1)
                            )
                    )

                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
