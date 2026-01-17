//
//  BalanceMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 08/01/2026.
//

import Foundation
import RealmSwift

/// Mapping utility responsible for transforming raw DTO's and `PersistenceStore` objects into our `Balance` domain object
public struct BalanceMapper {
    private static let isoDateFormatter: ISO8601DateFormatter = ISO8601DateFormatter()
    
    /// Transforms the API DTO into a Domain `Balance` object.
    ///
    /// - Parameter from: The `BalanceDto` object to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if mandatory enum fields are malformed.
    /// - Returns: A validated domain `Balance` object.
    public static func toDomain(from dto: BalanceDto) throws -> Balance {
        return Balance(
            clearedBalance: try CurrencyAndAmountMapper.toDomain(from: dto.clearedBalance),
            effectiveBalance: try CurrencyAndAmountMapper.toDomain(from: dto.effectiveBalance),
            pendingTransactions: try CurrencyAndAmountMapper.toDomain(from: dto.pendingTransactions),
        )
    }
    
    /// Transforms a `PersistenceStore` object into a Domain `Balance` object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors.invalidEmbeddedObject` if `PersistenceStore` object is nil or malformed.
    /// - Returns: A validated domain `Balance` object.
    public static func toDomain(from object: RealmBalance) throws -> Balance {
        // Attempt to get a valid persistence object clearedBalance and convert into CurrencyAndAmount.
        let clearedBalance: CurrencyAndAmount = try {
            if let poClearedBalance = object.clearedBalance {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: poClearedBalance)
                } catch let error {
                    throw error
                }
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        // Attempt to get a valid persistence object effectiveBalance and convert into CurrencyAndAmount.
        let effectiveBalance: CurrencyAndAmount = try {
            if let poEffectiveBalance = object.effectiveBalance {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: poEffectiveBalance)
                } catch let error {
                    throw error
                }
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        // Attempt to get a valid persistence object acceptedOverdraft and convert into CurrencyAndAmount.
        let pendingTransactions: CurrencyAndAmount = try {
            if let poPendingTransactions = object.pendingTransactions {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: poPendingTransactions)
                } catch let error {
                    throw error
                }
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        return Balance(
            clearedBalance: clearedBalance,
            effectiveBalance: effectiveBalance,
            pendingTransactions: pendingTransactions,
        )
    }
    
    /// Transforms `Balance` object into a `PersistenceStore` object.
    ///
    /// - Parameter from: The `Balance` object to be converted.
    /// - Returns: A validated `PersistenceStore` object.
    public static func toPersistence(from object: Balance) -> RealmBalance {
        return RealmBalance(
            clearedBalance: CurrencyAndAmountMapper.toPersistence(from: object.clearedBalance),
            effectiveBalance: CurrencyAndAmountMapper.toPersistence(from: object.effectiveBalance),
            pendingTransactions: CurrencyAndAmountMapper.toPersistence(from: object.pendingTransactions),
        )
    }
}
