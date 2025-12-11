//
//  JournalEntryRepository.swift
//  Rejinote
//
//  Created by Pramath S on 14/11/25.
//CRUD operations
//Any repository solution used (online/on device) will have to implement these methods.
import Foundation
protocol JournalEntryRepository {
    func create(_ journalEntry : JournalEntry) async throws(RepositoryError)
    func retrieve(for id : String) async throws(RepositoryError) -> JournalEntry
    func retrieveAll() async throws (RepositoryError) -> [JournalEntry]
    func update(for id : String, with toBeUpdatedJournalEntry : JournalEntry) async throws(RepositoryError)
    func delete(for id : String) async throws(RepositoryError)
}
