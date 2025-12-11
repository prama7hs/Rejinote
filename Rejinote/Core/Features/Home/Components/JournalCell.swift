//
//  JournalCell.swift
//  Rejinote
//
//  Created by Pramath S on 06/11/25.
//

import SwiftUI

struct JournalCell: View {
    let journalEntry : JournalEntry
    var onButtonPressed : () -> Void
    var body: some View {
        VStack(alignment: .leading,spacing: 8){
            headerView
            journalContent
            ratingView
        }
        .foregroundStyle(CustomColors.whiteColor)
        .padding()
        .background(CustomColors.secondaryBackgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}
extension JournalCell {
    private var ratingView : some View {
        Text(String(format : "%d / 5", journalEntry.wellBeingRating))
            .font(CustomFont.caption)
            .padding(.horizontal,8)
            .padding(.vertical, 4)
            .foregroundStyle(CustomColors.whiteColor)
            .overlay{
                RoundedRectangle(cornerRadius: 6)
                    .stroke(CustomColors.secondaryTextColor, lineWidth: 1)
            }
            .padding(.top,8)
            .bold()
    }
    private var journalContent : some View {
        Text(journalEntry.content)
            .lineLimit(2)
    }
    private var extraView : some View{
        Button {
            onButtonPressed()
        } label : {
            Image(systemName: "ellipsis")
                .foregroundStyle(CustomColors.accentColor)
                .fontWeight(.semibold)
                .font(.title3)
        }
    }
    private var headerView : some View {
        HStack{
            Image(systemName: "calendar")
            Text(journalEntry.postDate.formattedAsDayMonthYear())
                .font(CustomFont.callout)
            
            Spacer()
            extraView
            
        }
        .foregroundStyle(CustomColors.secondaryTextColor)
        
    }
}


