//
//  PersistenceStoreTests.swift
//  CoreTests
//
//  Created by Jamie-Rhys Edwards on 23/12/2025.
//

import XCTest
import RealmSwift
@testable import Core

final class PersistenceStoreTests: XCTestCase {
// MARK: Setup and Teardown
    
    var sut: PersistenceStore!
    var dateFormatter: DateFormatter!
    var isoDateFormatter: ISO8601DateFormatter!
    
    override func setUp() {
        let config = Realm.Configuration(inMemoryIdentifier: "testRealm")
        sut = PersistenceStore(configuration: config)
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        isoDateFormatter = ISO8601DateFormatter()
        isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    }
    
    override func tearDown() {
        sut = nil
    }
    
// MARK: Tests
    
    func test_saveAndFetch_successfullyPersistsObject() throws {
        // Setup
        let expected = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1993-06-02")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL.rawValue,
            account: RealmAccount(
                uuid: UUID(),
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Personal",
                feed: List<RealmFeedItem>(),
                balance: RealmBalance(
                    clearedBalance: RealmCurrencyAndAmount(
                        currency: CurrencyType.GBP.rawValue,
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
                ),
                savingsGoal: RealmSavingsGoal(
                    uuid: UUID(),
                    name: "Test Savings Goal",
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
            )
        )
        
        // When
        try sut.save(expected)
        let actual: RealmAccountHolder? = try sut.fetch(RealmAccountHolder.self, filter: nil).first
        
        // Then and Verify
        XCTAssertEqual(actual?.uuid, expected.uuid)
    }
    
    func test_deleteAll_successfullyDeletesAllObjects() throws {
        // Setup
        try sut.save(RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1993-06-02")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL.rawValue,
            account: RealmAccount(
                uuid: UUID(),
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Personal",
                feed: List<RealmFeedItem>(),
                balance: RealmBalance(
                    clearedBalance: RealmCurrencyAndAmount(
                        currency: CurrencyType.GBP.rawValue,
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
                ),
                savingsGoal: RealmSavingsGoal(
                    uuid: UUID(),
                    name: "Test Savings Goal",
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
            )
        ))
        
        let expected = 0
        
        // When
        try sut.deleteAll(RealmAccountHolder.self)
        
        // Then
        let actual = try sut.fetch(RealmAccountHolder.self).count
        
        // Verify
        XCTAssertEqual(actual, expected)
    }
}
