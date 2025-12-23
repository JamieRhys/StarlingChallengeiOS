//
//  PersistenceError.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/12/2025.
//

import Foundation

/// Represents high-level errors that can occur during data persistence operations.
///
/// These errors abstract underlying database-specific failures into a unified format
/// for the application's domain logic.
public enum PersistenceError: Error {
    /// The database was accessed from a thread other than the one it was created on.
    case threadMismatch
    
    /// An error occurred while attempting to write data to the store.
    /// Common issues: disk full, file permission issues, or database lock contention
    case writeError
    
    /// The database schema has changed (e.g. a new field has been added), but the
    /// persistent store has not been migrated to the new version.
    case migrationRequired
    
    /// An error occurred when trying a retrieval operation.
    /// This could be due to a malformed query or incompatible schema.
    case fetchError
    
    /// An unspecified error occurred.
    /// - Parameter Error: The underlying error caught from the persistence store.
    case unknownError(Error)
}
