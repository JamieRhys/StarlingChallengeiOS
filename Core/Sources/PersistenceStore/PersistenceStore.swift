//
//  PersistenceStore.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/12/2025.
//

import Foundation
import OSLog
import RealmSwift

public final class PersistenceStore: PersistenceStoreProtocol {
    /// Defines the blueprint for how Realm should work.
    private var configuration: Realm.Configuration
    
    /// Initialises `PersistenceStore` either with a default configuration or the one passed in by the caller.
    ///
    /// - Parameter configuration: A customer `Realm.Configuration` configuration.
    public init(configuration: Realm.Configuration = .defaultConfiguration) {
        self.configuration = configuration
        self.configuration.deleteRealmIfMigrationNeeded = true
        
        // Used for debug purposes only. This is used to find the Realm file located on the test device
        // so that it can be viewed in Realm Studio and verified.
        Logger.statistics.debug("Realm Path: \(Realm.Configuration.defaultConfiguration.fileURL!)")
    }
    
    /// Attempts to get the current instance of `Realm` and provides it to the calling function. It uses the passed
    /// `Realm.Configuration` to set up realm.
    ///
    /// - Throws: `PersistenceError` if creation is not successful.
    private func getRealm() throws -> Realm {
        do {
            return try Realm(configuration: configuration)
        } catch {
            Logger.statistics.error("Failed to create Realm: \(error)")
            throw mapError(error)
        }
    }
    
    public func save<T: Object>(_ object: T) throws {
        do {
            // Attempt to get the Realm instance
            let realm = try getRealm()
            
            // Try to write the instance to realm using the "upsert" strategy.
            // If the record exists, update it. If not, create it.
            try realm.write {
                realm.add(object, update: .all)
            }
        } catch {
            Logger.statistics.error("Failed to save object: \(error)")
            throw mapError(error)
        }
    }
    
    public func save<T: Object>(_ objects: [T]) throws {
        do {
            // Attempt to get the Realm instance
            let realm = try getRealm()
            
            // Try to write each instance to realm using the "upsert" strategy.
            // If the record exists, update it. If not, create it.
            try realm.write {
                realm.add(objects, update: .all)
            }
        } catch {
            Logger.statistics.error("Failed to save object: \(error)")
            throw mapError(error)
        }
    }
    
    public func fetch<T: Object>(_ type: T.Type, filter: NSPredicate? = nil) throws -> [T] {
        do {
            // Attempt to get the Realm instance
            let realm = try getRealm()
            
            // Attempt to fetch all objects relating to the provided type.
            var results = realm.objects(type)
            
            if let filter = filter {
                // If a filter is present, iterate and filter out the instances that are not
                // neeeded.
                results = results.filter(filter)
            }
            
            return Array(results)
        } catch {
            Logger.statistics.error("Failed to fetch object: \(error)")
            throw mapError(error)
        }
    }
    
    public func deleteAll<T: Object>(_ type: T.Type) throws {
        do {
            // Attempt to get the Realm instance
            let realm = try getRealm()
            
            // Attempt to fetch all objects relating to the provided type.
            let results = realm.objects(type)
            
            // Delete any that existed in the realm.
            try realm.write {
                realm.delete(results)
            }
        } catch {
            Logger.statistics.error("Failed to fetch object: \(error)")
            throw mapError(error)
        }
    }
    
    // MARK: - Error Mapping
    private func mapError(_ error: Error) -> PersistenceError {
        // Check for threading errors
        if error.localizedDescription.contains("incorrect thread") {
            return PersistenceError.threadMismatch
        }
        
        // Check for specific Realm Error codes
        if let realmError = error as? Realm.Error {
            switch realmError.code {
                case .schemaMismatch:
                    return PersistenceError.migrationRequired
                case .fileAccess, .filePermissionDenied, .fileNotFound:
                    return PersistenceError.writeError
                default:
                    break
            }
        }
        
        // Fallback to unknown error
        return PersistenceError.unknownError(error)
    }
}
