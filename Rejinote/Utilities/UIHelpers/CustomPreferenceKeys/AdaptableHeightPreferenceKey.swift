//
//  AdaptableHeightPreferenceKey.swift
//  Rejinote
//
//  Created by Pramath S on 10/11/25.
//

import SwiftUI
import Foundation
struct AdaptableHeightPreferenceKey: PreferenceKey {
static var defaultValue: CGFloat?
    static func reduce(value: inout CGFloat?, nextValue: () -> CGFloat?) {
        guard let nextValue = nextValue() else {return}
        value = nextValue
    }
}


