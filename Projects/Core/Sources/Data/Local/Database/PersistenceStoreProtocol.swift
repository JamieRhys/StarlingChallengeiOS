//
//  PersistenceStoreProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/12/2025.
//

import Foundation
import RealmSwift

/// Defines a persistence layer powered by RealmSwift.
public protocol PersistenceStoreProtocol {
    /// Persists a single `Object` to the store.
    ///
    /// This operation uses an "upsert" strategy wherein if an object with the same `PrimaryKey` exists
    /// in the store, it will be updated. However, if it does not, it will be created.
    ///
    /// - Parameter object: The `Object` instance to be persisted.
    /// - Throws: `PersistenceError.writeError` if the transaction fails.
    func save<T: Object>(_ object: T) throws
    
    /// Persists a collection of `Object` instances to the store.
    ///
    /// This operation uses an "upsert" strategy wherein if the object with the same `PrimaryKey` exists
    /// in the store, it will be updated. However, if it does not, it will be created.
    ///
    /// Batch saving is more performant when dealing with large datasets.
    ///
    /// - Parameter objects: An array of `Object` instances to be persisted.
    /// - Throws: `PersistenceError.writeError` if the transaction fails.
    func save<T: Object>(_ objects: [T]) throws
    
    /// Fetches objects of a specific type from the store.
    ///
    /// - Parameters
    ///     - type: The `Object` type to be fetched from the store.
    ///     - filter: An optional `NSPredicate` filter to refine the results at the database level.
    /// - Returns: An array containing the results. Note, the objects within the array are "live" and will stay in sync
    /// with the database.
    /// - Throws: `PersistenceError.fetchError` if the query is malformed
    ///           `PersistenceError.migrationNeeded` if the schema has changed.
    func fetch<T: Object>(_ type: T.Type, filter: NSPredicate?) throws -> [T]
    
    /// Deletes all objects of a specific type from the store.
    ///
    /// - Parameters:
    ///     - type: The `Object` type to be deleted from the store.
    /// - Throws: `PersistenceError.fetchError` if unable to fetch the object type.
    func deleteAll<T: Object>(_ type: T.Type) throws
}
