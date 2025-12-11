//
//  DateExt.swift
//  Rejinote
//
//  Created by Pramath S on 06/11/25.
//

import Foundation
extension Date {
    func formattedAsDayMonthYear() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM yyyy"
        return formatter.string(from: self)
    }
}
