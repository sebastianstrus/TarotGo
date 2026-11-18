//
//  CardView.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import SwiftUI

/// Displays the artwork of a single arcana.
struct CardView: View {
    let card: TarotCard
    let showFront: Bool

    init(card: TarotCard, showFront: Bool = true) {
        self.card = card
        self.showFront = showFront
    }

    var body: some View {
        GeometryReader { geometry in
            let cornerRadius = AppTheme.cardCornerRadius(forWidth: geometry.size.width)

            ZStack {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.white)

                if let uiImage = UIImage(named: card.imageName) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                        .cornerRadius(cornerRadius)
                } else {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(AppTheme.cardGradient)
                }

                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.gray, lineWidth: 1)
            }
        }
        .aspectRatio(1108.0 / 1900.0, contentMode: .fit)
    }
}

#Preview("Card Front") {
    CardView(card: TarotDeck.majorArcana[0])
        .frame(width: 200, height: 300)
        .padding()
        .background(Color.black)
}
