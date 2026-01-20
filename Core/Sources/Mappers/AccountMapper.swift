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
    public static func toDomain(
        accountDto: AccountDto,
        feedResponseDto: FeedResponseDto,
        balanceDto: BalanceDto,
        savingsGoalDto: SavingsGoalDto?,
    ) throws -> Account {
        dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        // Attempt to format the accountUid string to UUID
        guard let accountUid = UUID(uuidString: accountDto.accountUid) else {
            Logger.statistics.error("Failed to format 'accountUid' field into valid UUID: Provided: \(accountDto.accountUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert accountType to AccountType
        guard let accountType = AccountType.from(string: accountDto.accountType) else {
            Logger.statistics.error("Failed to convert Account Type: \(accountDto.accountType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert defaultCategory to UUID
        guard let defaultCategory = UUID(uuidString: accountDto.defaultCategory) else {
            Logger.statistics.error("Failed to format 'defaultCategory' field into valid UUID: Provided: \(accountDto.defaultCategory)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert currency to CurrencyType
        guard let currency = CurrencyType.from(string: accountDto.currency) else {
            Logger.statistics.error("Failed to convert Currency Type: \(accountDto.currency)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to format createdAt to ISO8601 Date
        guard let createdAt = dateFormatter.date(from: accountDto.createdAt) else {
            Logger.statistics.error("Failed to format 'createdAt': \(accountDto.createdAt)")
            throw MappingErrors.invalidDateFormat
        }
        
        // Iterate through each feed item and map to domain model.
        var feedItems: [FeedItem] = []
        for feedItemDto in feedResponseDto.feedItems {
            do {
                feedItems.append(try FeedItemMapper.toDomain(from: feedItemDto))
            } catch let error {
                throw error
            }
        }
        
        let balances = try BalanceMapper.toDomain(from: balanceDto)
        
        let savingsGoal: SavingsGoal? = try {
            if let dto = savingsGoalDto {
                return try SavingsGoalMapper.toDomain(from: dto)
            } else {
                return nil
            }
        }()
        
        return Account(
            accountUid: accountUid,
            accountType: accountType,
            defaultCategory: defaultCategory,
            currency: currency,
            createdAt: createdAt,
            name: accountDto.name,
            feed: feedItems,
            balance: balances,
            savingsGoal: savingsGoal,
        )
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
        
        let feedItems: [FeedItem] = try object.feed.map { item in
            do {
                return try FeedItemMapper.toDomain(from: item)
            } catch let error {
                throw error
            }
        }
        
        let balance: Balance = try {
            if let poBalance = object.balance {
                return try BalanceMapper.toDomain(from: poBalance)
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        let savingsGoal: SavingsGoal? = try {
            if let poSavingsGoal = object.savingsGoal {
                return try SavingsGoalMapper.toDomain(from: poSavingsGoal)
            } else {
                return nil
            }
        }()
        
        return Account(
            accountUid: object.uuid,
            accountType: accountType,
            defaultCategory: object.defaultCategory,
            currency: currencyType,
            createdAt: object.createdAt,
            name: object.name,
            feed: feedItems,
            balance: balance,
            savingsGoal: savingsGoal,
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
    public static func toPersistence(from object: Account) throws -> RealmAccount {
        let feed = List<RealmFeedItem>()
        for feedItem in object.feed {
            feed.append(try FeedItemMapper.toPersistenceStore(from: feedItem))
        }
        
        let savingsGoal: RealmSavingsGoal? = try {
            if let domain = object.savingsGoal {
                return try SavingsGoalMapper.toPersistenceStore(from: domain)
            } else {
                return nil
            }
        }()
        
        return RealmAccount(
            uuid: object.accountUid,
            accountType: object.accountType.rawValue,
            defaultCategory: object.defaultCategory,
            currencyType: object.currency.rawValue,
            createdAt: object.createdAt,
            name: object.name,
            feed: feed,
            balance: BalanceMapper.toPersistence(from: object.balance),
            savingsGoal: savingsGoal,
        )
    }
}
