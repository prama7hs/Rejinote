//
//  ViewExt.swift
//  Rejinote
//
//  Created by Pramath S on 10/11/25.
//

import Foundation
import SwiftUI
extension View {
    func readAndBindHeight(to height : Binding<CGFloat>) -> some View {
        self.modifier(AdaptableHeightModifier(currentHeight: height))
    }
}
