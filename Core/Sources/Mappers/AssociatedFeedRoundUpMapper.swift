//
//  AssociatedFeedRoundUpMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 03/01/2026.
//

import Foundation
import OSLog
import RealmSwift

/// Mapping utility responsible for transforming raw DTO's and `PersistenceStore` objects into our `AssociatedFeedRoundUp` domain object.
public struct AssociatedFeedRoundUpMapper {
    
    /// Transforms API DTO's into a Domain `AssociatedFeedRoundUp` object.
    ///
    /// - Parameter from: The DTO to map from
    /// - Throws: `MappingErrors` if mandatory fields are either missing, malformed or empty.
    /// - Returns: A validated `AssociatedFeedRoundUp` domain model.
    public static func toDomain(from dto: AssociatedFeedRoundUpDto) throws -> AssociatedFeedRoundUp {
        // Attempt to format 'goalCategoryUid' into a valid UUID.
        guard let goalCategoryUid = UUID(uuidString: dto.goalCategoryUid) else {
            Logger.statistics.error("Failed to format 'goalCategoryUid' field into valid UUID: Provided: \(dto.goalCategoryUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert 'amount' into a valid CurrencyAndAmount.
        guard let amount = try? CurrencyAndAmountMapper.toDomain(from: dto.amount) else {
            Logger.statistics.error("Could not map 'amount' field to valid CurrencyAndAmount. Provided: Amount - \(dto.amount.currency) | Minor Units - \(dto.amount.minorUnits)")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        return AssociatedFeedRoundUp(
            goalCategoryUid: goalCategoryUid,
            amount: amount,
        )
    }
    
    /// Transforms the `PersistenceStore` object into a Domain `AssociatedFeedRoundUp` object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors.invalidEmbeddedObject` if `amount` cannot be converted to `CurrencyAndAmount`.
    /// - Returns: A validated `AssociatedFeedRoundUp` domain model.
    public static func toDomain(from object: RealmAssociatedFeedRoundUp) throws -> AssociatedFeedRoundUp {
        // Attempt to convert 'amount' into a valid CurrencyAndAmount.
        guard let amount = try? CurrencyAndAmountMapper.toDomain(from: object.amount!) else {
            Logger.statistics.error("Could not map 'amount' field to valid CurrencyAndAmount. Provided: Amount - \(object.amount?.currency, default: "Not Provided") | Minor Units - \(object.amount?.minorUnits, default: "Not Provided")")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        return AssociatedFeedRoundUp(
            goalCategoryUid: object.goalCategoryUid,
            amount: amount,
        )
    }
    
    /// Transforms the domain `AssociatedFeedRoundUp` model object into a `PersistenceStore` model object.
    ///
    /// - Parameter from: The domain model to be converted.
    /// - Throws: `MappingErrors.invalidEmbeddedObject` if `amount` cannot be converted to persistence model.
    /// - Returns: A validated `RealmAssociatedFeedRoundUp` object.
    public static func toPersistence(from object: AssociatedFeedRoundUp) throws -> RealmAssociatedFeedRoundUp {
        // Attempt to convert amount into a valid PersistenceStore object
        guard let amount = try? CurrencyAndAmountMapper.toPersistence(from: object.amount) else {
            Logger.statistics.error("Could not map 'amount' field to valid CurrencyAndAmount. Provided: Amount - \(object.amount.currency, default: "Not Provided") | Minor Units - \(object.amount.minorUnits, default: "Not Provided")")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        return RealmAssociatedFeedRoundUp(
            goalCategoryUid: object.goalCategoryUid,
            amount: amount,
        )
    }
}
