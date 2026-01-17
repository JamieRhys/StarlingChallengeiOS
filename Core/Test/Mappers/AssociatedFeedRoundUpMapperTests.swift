//
//  AssociatedFeedRoundUpMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 03/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class AssociatedFeedRoundUpMapperTests: XCTestCase {
// MARK: - Setup and Teardown
    
    
    
// MARK: - Tests
    
    // DTO to Domain
    
    func test_DTOtoDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let expected = AssociatedFeedRoundUp(
            goalCategoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            )
        )
        
        let dto = AssociatedFeedRoundUpDto(
            goalCategoryUid: expected.goalCategoryUid.uuidString,
            amount: CurrencyAndAmountDto(
                currency: expected.amount.currency.toString(),
                minorUnits: expected.amount.minorUnits,
            )
        )
        
        // When
        let actual = try AssociatedFeedRoundUpMapper.toDomain(from: dto)
        
        // Then and Verify
        XCTAssertEqual(actual.goalCategoryUid, expected.goalCategoryUid)
        XCTAssertEqual(actual.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual.amount.minorUnits, expected.amount.minorUnits)
    }
    
    func test_DTOtoDomain_givenMalformedGoalCategoryUid_whenMappingToDomain_thenInvalidUUIDFormatMappingErrorThrown() throws {
        // Setup
        let expected = MappingErrors.invalidUUIDFormat
        
        let dto = AssociatedFeedRoundUpDto(
            goalCategoryUid: "not-a-valid-uuid",
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            )
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try AssociatedFeedRoundUpMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenMalformedAmount_whenMappingToDomain_thenInvalidEmbeddedObjectMappingErrorThrown() throws {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let dto = AssociatedFeedRoundUpDto(
            goalCategoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: "GBO",
                minorUnits: 400,
            )
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try AssociatedFeedRoundUpMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Persistence Store to Domain
    
    func test_PersistenceStoreToDomain_giveValidParams_whenMappingToDOmain_thenExpectedDomainObjectReturned() throws {
        // Setup
        let expected = AssociatedFeedRoundUp(
            goalCategoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            )
        )
        
        let pso = RealmAssociatedFeedRoundUp(
            goalCategoryUid: expected.goalCategoryUid,
            amount: RealmCurrencyAndAmount(
                currency: expected.amount.currency.rawValue,
                minorUnits: expected.amount.minorUnits,
            )
        )
        
        // When
        let actual = try AssociatedFeedRoundUpMapper.toDomain(from: pso)
        
        // Then and Verify
        XCTAssertEqual(actual.goalCategoryUid, expected.goalCategoryUid)
        XCTAssertEqual(actual.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual.amount.minorUnits, expected.amount.minorUnits)
    }
    
    func test_PersistenceStoreToDOmain_givenMalformedAmount_whenMappingToDomain_thenMappingErrorInvalidEmbeddedObjectThrown() throws {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmAssociatedFeedRoundUp(
            goalCategoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400,
            )
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try AssociatedFeedRoundUpMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Domain to Persistence Store
    
    func test_DomainToPersistenceStore_givenValidParams_whenSuccessfulMapping_thenExpectedPersistenceStoreObjectReturned() throws {
        // Setup
        let object = AssociatedFeedRoundUp(
            goalCategoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            )
        )
        
        let expected = RealmAssociatedFeedRoundUp(
            goalCategoryUid: object.goalCategoryUid,
            amount: RealmCurrencyAndAmount(
                currency: object.amount.currency.rawValue,
                minorUnits: object.amount.minorUnits,
            )
        )
        
        // When
        let actual = try AssociatedFeedRoundUpMapper.toPersistence(from: object)
        
        XCTAssertEqual(actual.goalCategoryUid, expected.goalCategoryUid)
        XCTAssertEqual(actual.amount!.currency, expected.amount!.currency)
        XCTAssertEqual(actual.amount!.minorUnits, expected.amount!.minorUnits)
    }
}
