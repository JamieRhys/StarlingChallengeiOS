//
//  CurrencyAndAmountMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 02/01/2026.
//

import Foundation
import OSLog
import RealmSwift

public struct CurrencyAndAmountMapper {
    
    /// Transforms API DTO's into a domain `CurrencyAndAmount` model object.
    ///
    /// - Parameter from: The `CurrencyAndAmountDto` to map from
    /// - Throws: `MappingErrors.invalidEnumType` if CurrencyType is malformed.
    /// - Returns: A validated `CurrencyAndAmount` domain model.
    public static func toDomain(from dto: CurrencyAndAmountDto) throws -> CurrencyAndAmount {
        // Attempt to convert currency into a valid CurrencyType.
        guard let currency = CurrencyType.from(string: dto.currency) else {
            Logger.statistics.error("Failed to convert Currency Type: \(dto.currency)")
            throw MappingErrors.invalidEnumType
        }
        
        return CurrencyAndAmount(
            currency: currency,
            minorUnits: dto.minorUnits,
        )
    }
    
    /// Transforms the `PersistenceStore` model object into a Domain `CurrencyAndAmount` model object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if CurrencyType is malformed.
    /// - Returns: A validated `CurrencyAndAmount` domain model.
    public static func toDomain(from object: RealmCurrencyAndAmount) throws -> CurrencyAndAmount {
        // Attempt to convert currency into a valid CurrencyType.
        guard let currency = CurrencyType(rawValue: object.currency) else {
            Logger.statistics.error("Failed to convert Currency Type: \(object.currency)")
            throw MappingErrors.invalidEnumType
        }
        
        return CurrencyAndAmount(
            currency: currency,
            minorUnits: object.minorUnits,
        )
    }
    
    /// Transforms the `CurrencyAndAmount` model objects into a `PersistenceStore` model object.
    ///
    /// - Parameter from: The `CurrencyAndAmount` domain model object to map from
    /// - Returns: A validated `PersistenceStore` model object.
    public static func toPersistence(from object: CurrencyAndAmount) throws -> RealmCurrencyAndAmount {
        return RealmCurrencyAndAmount(
            currency: object.currency.rawValue,
            minorUnits: object.minorUnits
        )
    }
}
