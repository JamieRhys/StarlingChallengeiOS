//
//  FeedItemMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 01/01/2026.
//

import Foundation
import OSLog
import RealmSwift

/// Mapping utility responsible for transforming raw DTO's and `PersistenceStore` objects into our `FeedItem` domain model.
public struct FeedItemMapper {
    private static let dateFormatter: ISO8601DateFormatter = ISO8601DateFormatter()
    
    /// Transforms API DTO's into a domain `FeedItem` model object.
    ///
    /// - Parameter from: The `FeedItemDto` to map from.
    /// - Throws: `MappingErrors` if mandatory fields like UUID, Date or Types are malformed.
    /// - Returns: A validated `FeedItem` domain model.
    ///
    /// - Note: All Dates are expected to be in ISO8601 standard format.
    public static func toDomain(from dto: FeedItemDto) throws -> FeedItem {
        // Attempt to format feedItemUid to a valid UUID.
        guard let feedItemUid = UUID(uuidString: dto.feedItemUid) else {
            Logger.statistics.error("Failed to format 'feedItemUid' field into valid UUID: Provided: \(dto.feedItemUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to format categoryUid into a valid UUID.
        guard let categoryUid = UUID(uuidString: dto.categoryUid) else {
            Logger.statistics.error("Failed to format UUID: \(dto.categoryUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to format transactingApplicationUserUid into a valid UUID.
        guard let transactingApplicationUserUid = UUID(uuidString: dto.transactingApplicationUserUid) else {
            Logger.statistics.error("Failed to format 'transactingApplicationUserUid' field into valid UUID: Provided: \(dto.transactingApplicationUserUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to format counterPartySubEntityUid into a valid UUID.
        guard let counterPartySubEntityUid = UUID(uuidString: dto.counterPartySubEntityUid) else {
            Logger.statistics.error("Failed to format 'counterPartySubEntityUid' field into valid UUID: Provided: \(dto.counterPartySubEntityUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert amount into a valid CurrencyAndAmount.
        guard let amount = try? CurrencyAndAmountMapper.toDomain(from: dto.amount) else {
            Logger.statistics.error("Could not map 'amount' field to valid CurrencyAndAmount. Provided: Amount - \(dto.amount.currency) | Minor Units - \(dto.amount.minorUnits)")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        // Attempt to convert sourceAmount into a valid CurrencyAndAmount.
        guard let sourceAmount = try? CurrencyAndAmountMapper.toDomain(from: dto.sourceAmount) else {
            Logger.statistics.error("Could not map 'sourceAmount' field to valid CurrencyAndAmount. Provided: Amount - \(dto.sourceAmount.currency) | Minor Units - \(dto.sourceAmount.minorUnits)")
            throw MappingErrors.invalidEmbeddedObject
        }
        
       let totalFeeAmount: CurrencyAndAmount? = try {
            if let totalFeeAmountDTO = dto.totalFeeAmount {
                do {
                    return try CurrencyAndAmountMapper.toDomain(from: dto.totalFeeAmount!)
                } catch {
                    throw MappingErrors.invalidEmbeddedObject
                }
            } else {
                return nil
            }
        }()
        
        // Attempt to convert direction into a valid DirectionType.
        guard let direction = DirectionType.from(string: dto.direction) else {
            Logger.statistics.error("Could not convert 'direction' into a DirectionType. Provided: \(dto.direction)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert source into a valid SourceType.
        guard let source = SourceType.from(string: dto.source) else {
            Logger.statistics.error("Could not convert 'source' into a SourceType. Provided: \(dto.source)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert sourceSubType into a valid SourceSubType.
        guard let sourceSubType = SourceSubType.from(string: dto.sourceSubType) else {
            Logger.statistics.error("Could not convert 'sourceSubType' into a SourceSubType. Provided: \(dto.sourceSubType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert status into a valid StatusType.
        guard let status = StatusType.from(string: dto.status) else {
            Logger.statistics.error("Could not convert 'status' into a StatusType. Provided: \(dto.status)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert counterPartyType into a valid CounterPartyType.
        guard let counterPartyType = CounterPartyType.from(string: dto.counterPartyType) else {
            Logger.statistics.error("Could not convert 'counterPartyType' into a CounterPartyType. Provided: \(dto.counterPartyType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert counterPartyType into a valid CounterPartyType.
        guard let counterPartyType = CounterPartyType.from(string: dto.counterPartyType) else {
            Logger.statistics.error("Could not convert 'counterPartyType' into a CounterPartyType. Provided: \(dto.counterPartyType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert country into a valid CountryType.
        guard let country = CountryType.from(string: dto.country) else {
            Logger.statistics.error("Could not convert 'country' into a CountryType. Provided: \(dto.country)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert spendingCategory into a valid SpendingCategory.
        guard let spendingCategory = SpendingCategoryType.from(string: dto.spendingCategory) else {
            Logger.statistics.error("Could not convert 'spendingCategory' into a SpendingCategoryType. Provided: \(dto.spendingCategory)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert updatedAt string into a valid ISO8601 Date.
        guard let updatedAt = dateFormatter.date(from: dto.updatedAt) else {
            Logger.statistics.error("Failed to format 'updatedAt' into Date. Provided: \(dto.updatedAt)")
            throw MappingErrors.invalidDateFormat
        }
        
        // Attempt to convert transactionTime string into a valid ISO8601 Date.
        guard let transactionTime = dateFormatter.date(from: dto.transactionTime) else {
            Logger.statistics.error("Failed to format 'transactionTime' into Date. Provided: \(dto.transactionTime)")
            throw MappingErrors.invalidDateFormat
        }
        
        // Attempt to convert settlementTime string into a valid ISO8601 Date.
        guard let settlementTime = dateFormatter.date(from: dto.settlementTime) else {
            Logger.statistics.error("Failed to format 'settlementTime' into Date. Provided: \(dto.settlementTime)")
            throw MappingErrors.invalidDateFormat
        }
        
        // Attempt to convert retryAllocationUntilTime string into a valid ISO8601 Date.
        guard let retryAllocationUntilTime = dateFormatter.date(from: dto.retryAllocationUntilTime) else {
            Logger.statistics.error("Failed to format 'retryAllocationUntilTime' into Date. Provided: \(dto.retryAllocationUntilTime)")
            throw MappingErrors.invalidDateFormat
        }
        
        let roundUp: AssociatedFeedRoundUp? = try {
            if let roundUpDTO = dto.roundUp {
                do {
                    return try AssociatedFeedRoundUpMapper.toDomain(from: roundUpDTO)
                } catch {
                    throw MappingErrors.invalidEmbeddedObject
                }
            } else {
                return nil
            }
        }()
        
        return FeedItem(
            feedItemUid: feedItemUid,
            categoryUid: categoryUid,
            amount: amount,
            sourceAmount: sourceAmount,
            direction: direction,
            updatedAt: updatedAt,
            transactionTime: transactionTime,
            settlementTime: settlementTime,
            retryAllocationUntilTime: retryAllocationUntilTime,
            source: source,
            sourceSubType: sourceSubType,
            status: status,
            transactingApplicationUserUid: transactingApplicationUserUid,
            counterPartyType: counterPartyType,
            counterPartyName: dto.counterPartyName,
            counterPartySubEntityUid: counterPartySubEntityUid,
            counterPartySubEntityName: dto.counterPartySubEntityName,
            counterPartySubEntityIdentifier: dto.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: dto.counterPartySubEntitySubIdentifier,
            exchangeRate: dto.exchangeRate,
            totalFees: dto.totalFees,
            totalFeeAmount: totalFeeAmount,
            reference: dto.reference,
            country: country,
            spendingCategory: spendingCategory,
            userNote: dto.userNote,
            roundUp: roundUp,
            hasAttachment: dto.hasAttachment,
            hasReceipt: dto.hasReceipt,
            batchPaymentDetails: nil
        )
    }
    
    /// Batch transforms the `FeedItemDto` model objects array into a Domain `FeedItem` model object array.
    ///
    /// - Parameter from: An array of `FeedItemDto` to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if malformed type fields are present.
    ///           `MappingErrors.invalidEmbeddedObject` if malformed embedded objects are present.
    /// - Returns: An array of `FeedItem` model objects.
    public static func toDomain(from dtos: [FeedItemDto]) throws -> [FeedItem] {
        do {
            var feedItems: [FeedItem] = []
            
            for object in dtos {
                feedItems.append(try toDomain(from: object))
            }
            
            return feedItems
        } catch let error {
            throw error
        }
    }
    
    /// Transforms the provided `PersistenceStore` object into a Domain `FeedItem` object.
    ///
    /// - Parameter from: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if Type Enums are malformed.
    ///           `MappingErrors.invalidEmbeddedObject` if an EmbeddedObject is malformed.
    /// - Returns: Valid domain `FeedItem` model object.
    public static func toDomain(from object: RealmFeedItem) throws -> FeedItem {
        // Attempt to convert direction into a valid DirectionType.
        guard let directionType = DirectionType(rawValue: object.direction) else {
            Logger.statistics.error("Could not convert 'direction' into a DirectionType. Provided: \(object.direction)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert source into a valid SourceType.
        guard let sourceType = SourceType(rawValue: object.source) else {
            Logger.statistics.error("Could not convert 'source' into a SoureceType. Provided: \(object.source)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert sourceSubType into a valid SourceSubType.
        guard let sourceSubType = SourceSubType(rawValue: object.sourceSubType) else {
            Logger.statistics.error("Could not convert 'sourceSubType' into a SourceSubType. Provided: \(object.sourceSubType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert statusType into a valid StatusType.
        guard let statusType = StatusType(rawValue: object.status) else {
            Logger.statistics.error("Could not convert 'statusType' into a StatusType. Provided: \(object.status)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert counterPartyType into a valid CounterPartyType.
        guard let counterPartyType = CounterPartyType(rawValue: object.counterPartyType) else {
            Logger.statistics.error("Could not convert 'counterPartyType' into a CounterPartyType. Provided: \(object.counterPartyType)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert country into a valid CountryType.
        guard let countryType = CountryType(rawValue: object.country) else {
            Logger.statistics.error("Could not convert 'countryType' into a CountryType. Provided: \(object.country)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert spendingCategory into a valid SpendingCategoryType
        guard let spendingCategoryType = SpendingCategoryType(rawValue: object.spendingCategory) else {
            Logger.statistics.error("Could not convert 'spendingCategoryType' into a SpendingCategoryType. Provided: \(object.spendingCategory)")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to convert amount into a valid CurrencyAndAmount.
        guard let poAmount = object.amount,
              let amount = try? CurrencyAndAmountMapper.toDomain(from: poAmount) else {
            Logger.statistics.error("Could not convert 'amount' into a CurrencyAndAmount. Provided: \(String(describing: object.amount))")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        // Attempt to convert sourceAmount into a valid CurrencyAndAmount.
        guard let poSourceAmount = object.sourceAmount,
              let sourceAmount = try? CurrencyAndAmountMapper.toDomain(from: poSourceAmount) else {
            Logger.statistics.error("Could not convert 'sourceAmount' into a CurrencyAndAmount. Provided: \(String(describing: object.sourceAmount))")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        // Attempt to convert totalFeeAmount into a valid CurrencyAndAmount (if present)
        let totalFeeAmount: CurrencyAndAmount? = try {
             if let poTotalFeeAmount = object.totalFeeAmount {
                 do {
                     return try CurrencyAndAmountMapper.toDomain(from: poTotalFeeAmount)
                 } catch {
                     throw MappingErrors.invalidEmbeddedObject
                 }
             } else {
                 return nil
             }
         }()
        
        // Attempt to convert roundUp into a valid AssociatedFeedRoundUp (if present)
        let roundUp: AssociatedFeedRoundUp? = try {
             if let poRoundUp = object.roundUp {
                 do {
                     return try AssociatedFeedRoundUpMapper.toDomain(from: poRoundUp)
                 } catch {
                     throw MappingErrors.invalidEmbeddedObject
                 }
             } else {
                 return nil
             }
         }()
        
        return FeedItem(
            feedItemUid: object.feedItemUid,
            categoryUid: object.categoryUid,
            amount: amount,
            sourceAmount: sourceAmount,
            direction: directionType,
            updatedAt: object.updatedAt,
            transactionTime: object.transactionTime,
            settlementTime: object.settlementTime,
            retryAllocationUntilTime: object.retryAllocationUntilTime,
            source: sourceType,
            sourceSubType: sourceSubType,
            status: statusType,
            transactingApplicationUserUid: object.transactingApplicationuserUid,
            counterPartyType: counterPartyType,
            counterPartyName: object.counterPartyName,
            counterPartySubEntityUid: object.counterPartySubEntityUid,
            counterPartySubEntityName: object.counterPartySubEntityName,
            counterPartySubEntityIdentifier: object.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: object.counterPartySubEntitySubIdentifier,
            exchangeRate: object.exchangeRate,
            totalFees: object.totalFees,
            totalFeeAmount: totalFeeAmount,
            reference: object.reference,
            country: countryType,
            spendingCategory: spendingCategoryType,
            userNote: object.userNote,
            roundUp: roundUp,
            hasAttachment: object.hasAttachement,
            hasReceipt: object.hasReceipt,
            batchPaymentDetails: nil,
        )
    }
    
    /// Batch transforms the `RealmFeedItem` model objects array into a Domain `FeedItem` model object array.
    ///
    /// - Parameter from: An array of `RealmFeedItem` to be converted.
    /// - Throws: `MappingErrors.invalidEnumType` if Type Enums are malformed.
    ///           `MappingErrors.invalidEmbeddedObject` if an EmbeddedObject is malformed.
    /// - Returns: An array of `FeedItem` model objects.
    public static func toDomain(from dtos: [RealmFeedItem]) throws -> [FeedItem] {
        do {
            var feedItems: [FeedItem] = []
            
            for object in dtos {
                feedItems.append(try toDomain(from: object))
            }
            
            return feedItems
        } catch let error {
            throw error
        }
    }
    
    public static func toPersistenceStore(from object: FeedItem) throws -> RealmFeedItem {
        // Convert totalFeeAmount to RealmCurrencyAndAmount (if present)
        let totalFeeAmount: RealmCurrencyAndAmount? = {
            if let poTotalFeeAmount = object.totalFeeAmount {
                return CurrencyAndAmountMapper.toPersistence(from: poTotalFeeAmount)
            } else {
                return nil
            }
        }()
        
        // Convert roundUp to a RealmAssociatedFeedRoundUp object (if present)
        let roundUp: RealmAssociatedFeedRoundUp? = try {
            if let poRoundUp = object.roundUp {
                do {
                    return try AssociatedFeedRoundUpMapper.toPersistence(from: poRoundUp)
                } catch {
                    throw MappingErrors.invalidEmbeddedObject
                }
            } else {
                return nil
            }
        }()
        
        return RealmFeedItem(
            feedItemUid: object.feedItemUid,
            categoryUid: object.categoryUid,
            amount: CurrencyAndAmountMapper.toPersistence(from: object.amount),
            sourceAmount: CurrencyAndAmountMapper.toPersistence(from: object.sourceAmount),
            direction: object.direction.rawValue,
            updatedAt: object.updatedAt,
            transactionTime: object.transactionTime,
            settlementTime: object.settlementTime,
            retryAllocationUntilTime: object.retryAllocationUntilTime,
            source: object.source.rawValue,
            sourceSubType: object.sourceSubType.rawValue,
            status: object.status.rawValue,
            transactingApplicationuserUid: object.transactingApplicationUserUid,
            counterPartyType: object.counterPartyType.rawValue,
            counterPartyName: object.counterPartyName,
            counterPartySubEntityUid: object.counterPartySubEntityUid,
            counterPartySubEntityName: object.counterPartySubEntityName,
            counterPartySubEntityIdentifier: object.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: object.counterPartySubEntitySubIdentifier,
            exchangeRate: object.exchangeRate,
            totalFees: object.totalFees,
            totalFeeAmount: totalFeeAmount,
            reference: object.reference,
            country: object.country.rawValue,
            spendingCategory: object.spendingCategory.rawValue,
            userNote: object.userNote,
            roundUp: roundUp,
            hasAttachement: object.hasAttachment,
            hasReceipt: object.hasReceipt
        )
    }
}
