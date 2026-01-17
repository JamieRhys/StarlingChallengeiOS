//
//  BalanceMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 08/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class BalanceMapperTests: XCTestCase {
// MARK: - Setup and Teardown
    
    private var isoDateFormatter: ISO8601DateFormatter!
    private var date: Date!
    
    override func setUp() {
        date = Date()
        isoDateFormatter = ISO8601DateFormatter()
        isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    }
    
// MARK: - Tests
    
    // DTO to Domain

    func test_DTOtoDOmain_givenValidParams_whenMapping_thenExpectedDomainModelReturned() {
        // Setup
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
        )
        
        let expected = Balance(
            clearedBalance: CurrencyAndAmount(
                currency: CurrencyType.from(string: balanceDto.clearedBalance.currency)!,
                minorUnits: balanceDto.clearedBalance.minorUnits
            ),
            effectiveBalance: CurrencyAndAmount(
                currency: CurrencyType.from(string: balanceDto.effectiveBalance.currency)!,
                minorUnits: balanceDto.effectiveBalance.minorUnits
            ),
            pendingTransactions: CurrencyAndAmount(
                currency: CurrencyType.from(string: balanceDto.pendingTransactions.currency)!,
                minorUnits: balanceDto.pendingTransactions.minorUnits
            )
        )
        
        // When
        let actual = try? BalanceMapper.toDomain(from: balanceDto)
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_DTOtoDOmain_givenMalformedClearedBalance_whenMapping_thenMappingErrorsInvalidEnumTypeThrown() {
        // Setup
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: "CurrencyType.GBP.toString()",
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: balanceDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // TODO: given malformed effective balance, when mapping, then MappingErrors.invalidEnumType thrown
    func test_DTOtoDOmain_givenMalformedEffectiveBalance_whenMapping_thenMappingErrorsInvalidEnumTypeThrown() {
        // Setup
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: "CurrencyType.GBP.toString()",
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: balanceDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // TODO: given malformed pending transactions, when mapping, then MappingErrors.invalidEnumType thrown
    func test_DTOtoDOmain_givenMalformedPendingTransactions_whenMapping_thenMappingErrorsInvalidEnumTypeThrown() {
        // Setup
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: "CurrencyType.GBP.toString()",
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: balanceDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Persistence Store to Domain
    
    func test_PersistenceStoreToDomain_givenValidParams_whenMapping_thenExpectedDomainModelReturned() {
        // Setup
        let expected = Balance(
            clearedBalance: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            )
        )
        
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: expected.clearedBalance.currency.rawValue,
                minorUnits: expected.clearedBalance.minorUnits,
            ),
            effectiveBalance: RealmCurrencyAndAmount(
                currency: expected.effectiveBalance.currency.rawValue,
                minorUnits: expected.effectiveBalance.minorUnits
            ),
            pendingTransactions: RealmCurrencyAndAmount(
                currency: expected.pendingTransactions.currency.rawValue,
                minorUnits: expected.pendingTransactions.minorUnits
            )
        )
        
        // When
        let actual = try? BalanceMapper.toDomain(from: pso)
        
        // Then and Verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_PersistenceStoreToDomain_givenNilClearedBalance_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: nil,
            effectiveBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            pendingTransactions: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceStoreToDomain_givenMalformedClearedBalance_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            effectiveBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            pendingTransactions: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // TODO: given nil effective balance, when mapping, then MappingErrors.invalidEmbeddedObject thrown
    func test_PersistenceStoreToDomain_givenNilEffectiveBalance_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            effectiveBalance: nil,
            pendingTransactions: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceStoreToDomain_givenMalformedEffectiveBalance_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            effectiveBalance: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            pendingTransactions: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceStoreToDomain_givenNilPendingTransactions_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            effectiveBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            pendingTransactions: nil
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceStoreToDomain_givenMalformedPendingTransactions_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let pso = RealmBalance(
            clearedBalance: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            effectiveBalance: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            pendingTransactions: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try BalanceMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
}
