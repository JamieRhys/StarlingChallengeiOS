//
//  SavingsGoalMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/01/2026.
//

import Foundation
import OSLog
import RealmSwift

/// Mapping utility responsible for transforming raw DTO's and `PersistenceStore` objects into `SavingsGoal` domain objects.
public struct SavingsGoalMapper {
    
    /// Transforms an API DTO into a domain `SavingsGoal` object.
    ///
    /// - Parameter from: The `SavingsGoalDto` to be mapped from
    /// - Throws: `MappingErrors` if mandatory fields are malformed.
    /// - Returns: A validated `SavingsGoal` domain model.
    public static func toDomain(from dto: SavingsGoalDto) throws -> SavingsGoal {
        
        // Attempt to format savingsGoalUid into a valid UUID.
        guard let savingsGoalUid = UUID(uuidString: dto.savingsGoalUid) else {
            Logger.statistics.error("Failed to format 'savingsGoalUid' field into valid UUID: Provided: \(dto.savingsGoalUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Check if target is nil and if not, attempt to map to valid CurrencyAndAmount
        let target: CurrencyAndAmount? = try {
            if let targetDto = dto.target {
                return try CurrencyAndAmountMapper.toDomain(from: targetDto)
            } else {
                return nil
            }
        }()
        
        // Check if totalSaved is nil and if not, attempt to map to valid CurrencyAndAmount
        let totalSaved: CurrencyAndAmount = try {
            if let totalSavedDto = dto.totalSaved {
                return try CurrencyAndAmountMapper.toDomain(from: totalSavedDto)
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        let savedPercentage = {
            if let savedPercentageDto = dto.savedPercentage {
                return savedPercentageDto
            } else {
                return 0
            }
        }()
        
        guard let state = StateType.from(string: dto.state) else {
            Logger.statistics.error("Could not convert 'state' into a StateType. Provided: \(dto.state)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to pull everything together and return a SavingsGoal object
        return SavingsGoal(
            savingsGoalUid: savingsGoalUid,
            name: dto.name,
            target: target,
            totalSaved: totalSaved,
            savedPercentage: savedPercentage,
            state: state
        )
    }
    
    /// Transforms the provided `PersistenceStore` object into a Domain `SavingsGoal` object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if Type Enums are malformed.
    ///           `MappingErrors.invalidEmbeddedObject` if an EmbeddedObject is malformed.
    public static func toDomain(from object: RealmSavingsGoal) throws -> SavingsGoal {
        // Attempt to convert state to a valid StateType
        guard let stateType = StateType(rawValue: object.state) else {
            Logger.statistics.error("Could not convert 'state' into a StateType. Provided: \(object.state)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert target into a valid CurrencyAndAmount
        let target: CurrencyAndAmount? = try {
            if let poTarget = object.target {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: poTarget)
                } catch {
                    throw MappingErrors.invalidEmbeddedObject
                }
            } else {
                return nil
            }
        }()
        
        // Attempt to convert totalSaved into a valid CurrencyAndAmount
        let totalSaved: CurrencyAndAmount = try {
            if let poTotalSaved = object.totalSaved {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: poTotalSaved)
                } catch {
                    throw MappingErrors.invalidEmbeddedObject
                }
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        return SavingsGoal(
            savingsGoalUid: object.uuid,
            name: object.name,
            target: target,
            totalSaved: totalSaved,
            savedPercentage: object.savedPercentage,
            state: stateType,
        )
    }
    
    public static func toPersistenceStore(from object: SavingsGoal) throws -> RealmSavingsGoal {
        let target: RealmCurrencyAndAmount? = {
            if let domain = object.target {
                return CurrencyAndAmountMapper.toPersistence(from: domain)
            } else {
                return nil
            }
        }()
        
        return RealmSavingsGoal(
            uuid: object.savingsGoalUid,
            name: object.name,
            target: target,
            totalSaved: CurrencyAndAmountMapper.toPersistence(from: object.totalSaved),
            savedPercentage: object.savedPercentage,
            state: object.state.rawValue,
        )
    }
}
