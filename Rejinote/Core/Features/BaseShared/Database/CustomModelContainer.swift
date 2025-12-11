//
//  CustomModelContainer.swift
//  Rejinote
//
//  Created by Pramath S on 10/12/25.
//
import SwiftData
final class CustomModelContainer {
    static let container : ModelContainer = {
        do {
            let schema = Schema([JournalEntryLocalModel.self])
            return try ModelContainer(for : schema , configurations : [])
        } catch {
            fatalError("DB Error")
        }
    }()
}
