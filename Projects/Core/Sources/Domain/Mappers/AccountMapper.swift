//
//  AccountMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 01/01/2026.
//

import Foundation
import OSLog
import RealmSwift

/// Mapping utlitiy responsible for transforming raw DTO's and `PersistenceStore` objects into our `Account` domain model.
public struct AccountMapper {
    private static let dateFormatter: ISO8601DateFormatter = ISO8601DateFormatter()
    
    /// Transforms API DTO's into a domain `Account` model object.
    ///
    /// - Parameter from: The `AccountDto` to map from
    /// - Throws: `MappingErrors` if mandatory fields like UUID, Date or Types are malformed.
    /// - Returns: A validated `Account` domain model.
    ///
    /// - Note: createdAt is expected to be in an ISO8601 standard format.
    public static func toDomain(from dto: AccountDto) throws -> Account {
        dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        // Attempt to format the accountUid string to UUID
        guard let accountUid = UUID(uuidString: dto.accountUid) else {
            Logger.statistics.error("Failed to format 'accountUid' field into valid UUID: Provided: \(dto.accountUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert accountType to AccountType
        guard let accountType = AccountType.from(string: dto.accountType) else {
            Logger.statistics.error("Failed to convert Account Type: \(dto.accountType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert defaultCategory to UUID
        guard let defaultCategory = UUID(uuidString: dto.defaultCategory) else {
            Logger.statistics.error("Failed to format 'defaultCategory' field into valid UUID: Provided: \(dto.defaultCategory)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert currency to CurrencyType
        guard let currency = CurrencyType.from(string: dto.currency) else {
            Logger.statistics.error("Failed to convert Currency Type: \(dto.currency)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to format createdAt to ISO8601 Date
        guard let createdAt = dateFormatter.date(from: dto.createdAt) else {
            Logger.statistics.error("Failed to format 'createdAt': \(dto.createdAt)")
            throw MappingErrors.invalidDateFormat
        }
        
        return Account(
            accountUid: accountUid,
            accountType: accountType,
            defaultCategory: defaultCategory,
            currency: currency,
            createdAt: createdAt,
            name: dto.name,
        )
    }
    
    /// Batch transforms the `AccountDto` model objects into an array of Domain `Account` model objects.
    ///
    /// - Parameter from: An array of `AccountDto` model objects to be converted.
    /// - Returns: An array of `Account` model objects.
    public static func toDomain(from objects: [AccountDto]) throws -> [Account] {
        do {
            var accounts: [Account] = []
            
            for object in objects {
                accounts.append(try toDomain(from: object))
            }
            
            return accounts
        } catch let error {
            throw error
        }
    }
    
    
    
    /// Transforms the `PersistenceStore` model object into a Domain `Account` model object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors` if `AccountType` or `CurrencyType` are malformed or out of bounds.
    /// - Returns: A validated `Account` domain model.
    public static func toDomain(from object: RealmAccount) throws -> Account {
        // Attempt to convert accountType to an AccountType enum
        guard let accountType = AccountType(rawValue: object.accountType) else {
            Logger.statistics.error("Failed to convert Account Type: \(object.accountType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert currencyType into a CurrencyType enum.
        guard let currencyType = CurrencyType(rawValue: object.currencyType) else {
            Logger.statistics.error("Failed to convert Currency Type: \(object.currencyType)")
            throw MappingErrors.invalidEnumType
        }
        
        return Account(
            accountUid: object.uuid,
            accountType: accountType,
            defaultCategory: object.defaultCategory,
            currency: currencyType,
            createdAt: object.createdAt,
            name: object.name,
            currentlySelected: object.currentlySelected,
        )
    }
    
    /// Batch transforms the `PersistenceStore` model objects into an array of Domain `Account` model objects.
    ///
    /// - Parameter from: A `List` of `RealmAccount` model objects to be converted.
    /// - Throws: `MappingErrors` if the `RealmAccount` cannot be mapped into an `Account`.
    /// - Returns: an Array of `Account` domain model objects.
    public static func toDomain(from objects: List<RealmAccount>) throws -> [Account] {
        var accounts: [Account] = []
        for object in objects {
            do {
                let account = try toDomain(from: object)
                
                accounts.append(account)
            } catch let error as MappingErrors {
                Logger.statistics.error("Failed to map RealmAccount to Account: \(error)")
                throw error
            }
        }
        
        return accounts
    }
    
    /// Transforms the `Account` domain model object into a `PersistenceStore` model object.
    ///
    /// - Parameter from: The domain model object to be converted
    /// - Returns: A validated `PersistenceStore` model object.
    public static func toPersistence(from object: Account) -> RealmAccount {
        return RealmAccount(
            uuid: object.accountUid,
            accountType: object.accountType.rawValue,
            defaultCategory: object.defaultCategory,
            currencyType: object.currency.rawValue,
            createdAt: object.createdAt,
            name: object.name,
            currentlySelected: object.currentlySelected,
        )
    }
    
    /// Batch transforms the `Account` model objects into an array of Domain `PersistenceStore` model objects.
    ///
    /// - Parameter from: An array of `Account` model objects to be converted.
    /// - Returns: a List of `PersistenceStore` model objects.
    public static func toPersistence(from objects: [Account]) -> List<RealmAccount> {
        var accounts: List<RealmAccount> = List<RealmAccount>()
        
        for object in objects {
            accounts.append(toPersistence(from: object))
        }
        
        return accounts
    }
}
