//
//  CurrencyAndAmountMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 02/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class CurrencyAndAmountMapperTests: XCTestCase {
// MARK: - Setup and Teardown
    
    
    
// MARK: - Tests
    
    // DTO to Domain
    
    func test_DTOtoDOmain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let dto = CurrencyAndAmountDto(
            currency: CurrencyType.GBP.toString(),
            minorUnits: 400
        )
        
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 400
        )
        
        // When
        let actual: CurrencyAndAmount = try CurrencyAndAmountMapper.toDomain(from: dto)
        
        // Then and Verify
        XCTAssertEqual(actual.currency, expected.currency)
        XCTAssertEqual(actual.minorUnits, expected.minorUnits)
    }
    
    func test_DTOtoDomain_givenMalformedCurrencyTypeField_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let dto = CurrencyAndAmountDto(
            currency: "GBO",
            minorUnits: 400,
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try CurrencyAndAmountMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // PersistenceStore to Domain
    
    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmCurrencyAndAmount(
            currency: CurrencyType.GBP.rawValue,
            minorUnits: 400,
        )
        
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 400
        )
        
        // When
        let actual = try CurrencyAndAmountMapper.toDomain(from: pso)
        
        // Then and Verify
        XCTAssertEqual(actual.currency, expected.currency)
        XCTAssertEqual(actual.minorUnits, expected.minorUnits)
    }
    
    func test_PersistenceStoreToDomain_givenMalformedCurrencyType_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let pso = RealmCurrencyAndAmount(
            currency: -1,
            minorUnits: 400,
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try CurrencyAndAmountMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Domain to PersistenceStore
    
    func test_DomainToPersistenceStore_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedPersistenceStoreObject() {
        // Setup
        let domain = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 400,
        )
        
        let expected = RealmCurrencyAndAmount(
            currency: CurrencyType.GBP.rawValue,
            minorUnits: 400,
        )
        
        // When
        let actual = try? CurrencyAndAmountMapper.toPersistence(from: domain)
        
        // Then and Verify
        XCTAssertEqual(actual?.currency, expected.currency)
        XCTAssertEqual(actual?.minorUnits, expected.minorUnits)
    }
}
