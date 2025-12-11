//
//  AdaptableHeightModifier.swift
//  Rejinote
//
//  Created by Pramath S on 10/11/25.
//

import Foundation
import SwiftUI
struct AdaptableHeightModifier : ViewModifier {
    @Binding var currentHeight : CGFloat
    private var sizeView : some View {
        GeometryReader  { proxy in
            Color.clear
                .preference(key: AdaptableHeightPreferenceKey.self, value: proxy.size.height)
        }
    }
    func body(content: Content) -> some View {
        content
            .background(sizeView)
            .onPreferenceChange(AdaptableHeightPreferenceKey.self){height in
                if let height {
                    currentHeight = height
                }
                
            }
    }
}
