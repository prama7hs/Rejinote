import SwiftData
import Foundation

@ModelActor
actor LocalJournalEntryRepository: JournalEntryRepository {
    func create(_ journalEntry: JournalEntry) async throws(RepositoryError) {
        let localJournalEntry = JournalEntryLocalModel(
            id: journalEntry.id,
            postDate: journalEntry.postDate,
            content: journalEntry.content,
            wellBeingRating: journalEntry.wellBeingRating
        )
        modelContext.insert(localJournalEntry)
        do {
            try modelContext.save()
        } catch {
            throw .saveFailed
        }
    }

    func retrieve(for id: String) async throws(RepositoryError) -> JournalEntry {
        // TODO: actually fetch with SwiftData
        return JournalEntry(postDate: Date(), content: "None", wellBeingRating: 3)
    }

  
    private func retrieveLocalModel(for id: String) throws(RepositoryError) -> JournalEntryLocalModel {
        let predicate = #Predicate<JournalEntryLocalModel> { $0.id == id }
        var descriptor = FetchDescriptor(predicate: predicate)
        descriptor.fetchLimit = 1

        do {
            if let journalLocalModel = try modelContext.fetch(descriptor).first {
                return journalLocalModel
            }
            throw RepositoryError.updateFailed
        } catch {
            throw .unknown
        }
    }

    func retrieveAll() async throws(RepositoryError) -> [JournalEntry] {
        do {
            let journalEntriesLocal = try modelContext.fetch(
                FetchDescriptor<JournalEntryLocalModel>()
            )

            let journalEntries = journalEntriesLocal.map {
                JournalEntry(
                    id: $0.id,
                    postDate: $0.postDate,
                    content: $0.content,
                    wellBeingRating: $0.wellBeingRating
                )
            }
            return journalEntries
        } catch {
            throw .unknown
        }
    }

    func update(for id: String, with toBeUpdatedJournalEntry: JournalEntry) async throws(RepositoryError) {
        do {
          
            let fetchedLocalJournal = try retrieveLocalModel(for: id)

            if fetchedLocalJournal.content != toBeUpdatedJournalEntry.content ||
                fetchedLocalJournal.wellBeingRating != toBeUpdatedJournalEntry.wellBeingRating {

                fetchedLocalJournal.content = toBeUpdatedJournalEntry.content
                fetchedLocalJournal.wellBeingRating = toBeUpdatedJournalEntry.wellBeingRating
            }

            try modelContext.save()
        } catch {
            throw .updateFailed
        }
    }

    func delete(for id: String) async throws(RepositoryError) {
        do {
            try modelContext.delete(
                model: JournalEntryLocalModel.self,
                where: #Predicate { $0.id == id }
            )
            try modelContext.save()
        } catch {
            throw .deleteFailed
        }
    }
}

