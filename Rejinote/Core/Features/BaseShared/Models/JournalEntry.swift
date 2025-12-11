//
//  JournalEntry.swift
//  Rejinote
//
//  Created by Pramath S on 06/11/25.
//
import Foundation
import SwiftData
struct JournalEntry : Identifiable {
    let id : String
    let postDate : Date
    let content : String
    let wellBeingRating : Int
   
    init(id: String = UUID().uuidString, postDate: Date, content: String, wellBeingRating: Int) {
        self.id = id
        self.postDate = postDate
        self.content = content
        self.wellBeingRating = wellBeingRating
    }
}
@Model
class JournalEntryLocalModel {
    @Attribute(.unique) var id : String
    var postDate : Date
    var content : String
    var wellBeingRating : Int
    init(id: String, postDate: Date, content: String, wellBeingRating: Int) {
        self.id = id
        self.postDate = postDate
        self.content = content
        self.wellBeingRating = wellBeingRating
    }
}
