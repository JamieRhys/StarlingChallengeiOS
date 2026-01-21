//
//  SavingsGoalMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class SavingsGoalMapperTests: XCTestCase {
// MARK: - Setup and Teardown
    
// MARK: - DTO to Domain Tests
    
    func test_DTOtoDomain_givenValidParams_whenMapping_thenReturnsValidDomainObject() throws {
        // Setup
        let dto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test saving goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString()
        )
        
        let expected = SavingsGoal(
            savingsGoalUid: UUID(uuidString: dto.savingsGoalUid)!,
            name: dto.name,
            target: try CurrencyAndAmountMapper.toDomain(from: dto.target!),
            totalSaved: try CurrencyAndAmountMapper.toDomain(from: dto.totalSaved!),
            savedPercentage: dto.savedPercentage!,
            state: StateType.from(string: dto.state)!,
        )
        
        // When
        let actual = try? SavingsGoalMapper.toDomain(from: dto)
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_DTOtoDomain_givenNilTarget_whenMapping_thenThrowsInvalidEmbeddedObjectMappingError() throws {
        // Setup
        let dto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test saving goal",
            target: nil,
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString()
        )
        
        let expected = SavingsGoal(
            savingsGoalUid: UUID(uuidString: dto.savingsGoalUid)!,
            name: dto.name,
            target: nil,
            totalSaved: try CurrencyAndAmountMapper.toDomain(from: dto.totalSaved!),
            savedPercentage: dto.savedPercentage!,
            state: StateType.from(string: dto.state)!,
        )
        
        // When
        let actual = try? SavingsGoalMapper.toDomain(from: dto)
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_DTOtoDomain_givenMalformedSavingsGoalUid_whenMapping_thenThrowsInvalidUUIDFormatMappingError() throws {
        // Setup
        let dto = SavingsGoalDto(
            savingsGoalUid: "UUID().uuidString",
            name: "Test saving goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString()
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When
        do {
            let _ = try SavingsGoalMapper.toDomain(from: dto)
            XCTFail("Expected to fail, got success instead.")
        } catch let actual as MappingErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_DTOtoDomain_givenNilTotalSaved_whenMapping_thenThrowsInvalidEmbeddedObjectMappingError() throws {
        // Setup
        let dto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test saving goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: nil,
            savedPercentage: 50,
            state: StateType.ACTIVE.toString()
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, then and verify
        XCTAssertThrowsError(try SavingsGoalMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenMalformedStateType_whenMapping_thenThrowsInvalidEnumTypeMappingError() throws {
        // Setup
        let dto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test saving goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: "StateType.ACTIVE.toString()"
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try SavingsGoalMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
// MARK: - PersistenceStore to Domain Tests
    
    func test_givenValidParams_whenMappingPersistenceStoreToDomain_thenReturnsExpectedObject() throws {
        // Setup
        let pso = RealmSavingsGoal(
            uuid: UUID(),
            name: "Test Goal",
            target: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            totalSaved: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.rawValue
        )
        
        let expected = SavingsGoal(
            savingsGoalUid: pso.uuid,
            name: pso.name,
            target: try CurrencyAndAmountMapper.toDomain(from: pso.target!),
            totalSaved: try CurrencyAndAmountMapper.toDomain(from: pso.totalSaved!),
            savedPercentage: pso.savedPercentage,
            state: StateType(rawValue: pso.state)!
        )
        
        // When
        let actual = try SavingsGoalMapper.toDomain(from: pso)
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenNilTarget_whenMappingPersistenceStoreToDomain_thenExpectedObjectReturned() throws {
        // Setup
        let pso = RealmSavingsGoal(
            uuid: UUID(),
            name: "Test Goal",
            target: nil,
            totalSaved: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.rawValue
        )
        
        let expected = SavingsGoal(
            savingsGoalUid: pso.uuid,
            name: pso.name,
            target: nil,
            totalSaved: try CurrencyAndAmountMapper.toDomain(from: pso.totalSaved!),
            savedPercentage: pso.savedPercentage,
            state: StateType(rawValue: pso.state)!
        )
        
        // When
        let actual = try SavingsGoalMapper.toDomain(from: pso)
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenNilTotalSaved_whenMappingPersistenceStoreToDomain_thenInvalidEmbeddedObjectMappingErrorThrown() throws {
        // Setup
        let pso = RealmSavingsGoal(
            uuid: UUID(),
            name: "Test Goal",
            target: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            totalSaved: nil,
            savedPercentage: 50,
            state: StateType.ACTIVE.rawValue
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, then and verify
        XCTAssertThrowsError(try SavingsGoalMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_givenMalformedState_whenMappingPersistenceStoreToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let pso = RealmSavingsGoal(
            uuid: UUID(),
            name: "Test Goal",
            target: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            totalSaved: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: -1
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, then and verify
        XCTAssertThrowsError(try SavingsGoalMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
}
