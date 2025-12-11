//
//  InMemoryJournalEntriesRepository.swift
//  Rejinote
//
//  Created by Pramath S on 14/11/25.
//
enum RepositoryError : Error {
    case notFound
    case emptyData
    case deleteFailed
    case updateFailed
    case saveFailed
    case unknown
}
import Foundation
actor InMemoryJournalEntriesRepository : JournalEntryRepository {
    private var entries : [JournalEntry] = []
    func create(_ journalEntry: JournalEntry) async throws (RepositoryError) {
        do {
            try await Task.sleep(nanoseconds: 1 * 500_000_000)
            entries.append(journalEntry)
        } catch {
            throw .saveFailed
        }

    }
    
    func retrieve(for id: String) async throws(RepositoryError) -> JournalEntry {
        
        do{
            try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
            let entry = entries.first(where: {$0.id == id})
            guard let entry else {
                throw RepositoryError.notFound
            }
            return entry
        } catch {
            fatalError("Unknown Error in retrieving data")
        }
    }
    
    func retrieveAll() async throws (RepositoryError) -> [JournalEntry] {
        do {
            try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
        } catch {
            throw .unknown
        }
        return entries
    }
        
        func update(for id: String, with toBeUpdatedJournalEntry: JournalEntry) async throws (RepositoryError) {
            do {
                try await Task.sleep(nanoseconds: 1 * 500_000_000)
                guard let index = entries.firstIndex(where: {$0.id == id}) else {
                    throw RepositoryError.updateFailed
                }
                let fetchedEntry = entries[index]
                if fetchedEntry.content != toBeUpdatedJournalEntry.content || fetchedEntry.wellBeingRating != toBeUpdatedJournalEntry.wellBeingRating {
                    entries[index] = toBeUpdatedJournalEntry
                }
            } catch RepositoryError.updateFailed {
                throw RepositoryError.updateFailed
            } catch {
                throw .notFound
            }
        }
        
        func delete(for id: String) async throws (RepositoryError){
            do {
                try await Task.sleep(nanoseconds: 1 * 500_000_000)
                guard let index = entries.firstIndex(where: {$0.id == id}) else {
                    throw RepositoryError.notFound
                }
                entries.remove(at: index)
            }catch RepositoryError.notFound {
                throw .notFound
            } catch {
                fatalError()
            }
        }
        
        
    }

