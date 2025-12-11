//
//  AddEntryView.swift
//  Rejinote
//
//  Created by Pramath S on 08/11/25.
//

import SwiftUI

struct AddEntryView: View {
    @Environment(\.dismiss) var dismiss
    @State private var animationOn : Bool = false
    @Binding var JournalText : String
     var ratings : [Int] = [1,2,3,4,5]
    @Binding var selectedRating : Int
    var body: some View {
        VStack{
            exitButton
            EmojiSection
            TextSection
                .padding(.horizontal)
            RatingView
            Spacer()
            
        }
        .onAppear{
            animationOn.toggle()
    }
    }
}
extension AddEntryView {
    private var exitButton : some View {
        HStack{
            Spacer()
            Button{
                dismiss()
            }
            label:{
                Image(systemName: "xmark.app")
            }
        }.foregroundStyle(CustomColors.whiteColor)
            .padding()
    }
    private var EmojiSection : some View {
        VStack(spacing : 15){
            Image(
                systemName: "face.dashed.fill"
            )
            .symbolRenderingMode(.palette)
            .foregroundStyle(CustomColors.accentColor)
            .font(.system(size: 50))
            Text("How do you feel ?")
                .font(CustomFont.subtitle)
                .bold()
                .padding(.bottom,15)
                .minimumScaleFactor(0.7)
                .lineLimit(1)
                .foregroundStyle(CustomColors.whiteColor)
        }.symbolEffect(.breathe, options : .repeat(2).speed(0.2), value : animationOn)
    }
    private var TextSection : some View {
        TextField("", text: $JournalText, prompt: Text("Describe your day..."),axis : .vertical)
            .foregroundStyle(CustomColors.whiteColor)
            .font(CustomFont.body)
            .fontWeight(.semibold)
            .padding()
            .lineLimit(7,reservesSpace: true)
            .background(CustomColors.backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 15))
    }
    private var RatingView : some View {
        HStack(spacing : 16){
            
            Text("Rating")
                .textCase(.uppercase)
                .bold()
                .font(CustomFont.callout)
            Menu{
                ForEach(ratings,id : \.self){rating in
                    Button(String(rating)){
                        selectedRating = rating
                    }
                }
            }label : {
                Text(String(format : "%d / 5",selectedRating))
                    .padding(10)
                    .background {
                        RoundedRectangle(cornerRadius: 10).fill(CustomColors.backgroundColor)
                    }.fixedSize()
            }
            .padding(.top)
        }
    }
}
    #Preview {
        ZStack{
            CustomColors.backgroundColor.ignoresSafeArea()
                .sheet(isPresented: .constant(true)){
                    AddEntryView(JournalText: .constant(""), selectedRating: .constant(3))
                    
                        .presentationDetents([.medium,.large])
                        .presentationDragIndicator(.visible)
                        .presentationBackground(.thinMaterial)
                }
        }
    }

