//
//  HomeViewModel.swift
//  Rejinote
//
//  Created by Pramath S on 10/11/25.
//

import Foundation
import SwiftUI

final class HomeViewModel : ObservableObject {
    @Published private(set) var journalEntries : [JournalEntry] = []
    private var currentSelectedJournalEntry : JournalEntry?
    @Published var journalContent : String = ""
    @Published var rating : Int = 3
    private let journalEntriesRepository : JournalEntryRepository
    init(journalEntriesRepository : JournalEntryRepository = LocalJournalEntryRepository(modelContainer: CustomModelContainer.container)) {
        self.journalEntriesRepository = journalEntriesRepository
    }
    func fillJournalData(for entry : JournalEntry){
        self.journalContent = entry.content
        self.rating = entry.wellBeingRating
        self.currentSelectedJournalEntry = entry
    }
    func checkDataPresent() -> Bool {
        return !journalEntries.isEmpty
    }
    func saveOrUpdateJournalEntry() async{
        if currentSelectedJournalEntry == nil {
            await saveJournalEntry()
        }
        else {
            await updateJournalEntry()
        }
    }
    private func deferValues() async{
        await MainActor.run{
            journalContent.removeAll()
            currentSelectedJournalEntry = nil
            rating = 3
        }
    }
    private func updateJournalEntry() async {
        guard let entry = currentSelectedJournalEntry, !journalContent.isEmpty else {
            await deferValues()
            return}
        guard entry.content != journalContent || entry.wellBeingRating != rating else {
            await deferValues()
            return}
        let toBeUpdatedEntry = JournalEntry(postDate: entry.postDate, content: journalContent, wellBeingRating: rating)
        do {
            try await journalEntriesRepository.update(for: entry.id, with: toBeUpdatedEntry)
            await retrieveAllJournalEntries()
            
        } catch {
            debugPrint("Error updating")
        }
        await deferValues()
    }
    private func saveJournalEntry () async {
        guard !journalContent.isEmpty else {return}
        let journalEntry = JournalEntry(postDate: Date(), content: journalContent, wellBeingRating: rating)
        do {
            try await journalEntriesRepository.create(journalEntry)
            await retrieveAllJournalEntries()
        } catch {
            debugPrint("Error : \(error)")
        }
        await MainActor.run {
            journalContent.removeAll()
            rating = 3
        }
    }
    func deleteJournalEntry(journalEntry : JournalEntry) async {
        do{
            try await journalEntriesRepository.delete(for: journalEntry.id)
            await retrieveAllJournalEntries()
        } catch {
            debugPrint("delete error")
        }

    }
    func retrieveAllJournalEntries() async {
        let entries = try? await journalEntriesRepository.retrieveAll()
        let sortedEntries = entries?.sorted{$0.postDate > $1.postDate }
        await MainActor.run {
            journalEntries = sortedEntries ?? []
        }
    }

}
